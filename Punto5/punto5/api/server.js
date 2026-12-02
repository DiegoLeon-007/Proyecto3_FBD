/**
 * Wheels Alpes – Entrega 3 NoSQL – Punto 5
 * API REST intermedia entre Oracle APEX y MongoDB (base wheels_alpes).
 *
 * APEX consume estos endpoints con REST Data Sources (reportes) y con
 * APEX_WEB_SERVICE.MAKE_REST_REQUEST (procesos de escritura).
 *
 * Colecciones: usuarios, viajes, resenas, calificaciones_pasajeros
 */
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { MongoClient, ObjectId } = require('mongodb');

const MONGO_URI = process.env.MONGO_URI || 'mongodb://localhost:27017';
const MONGO_DB = process.env.MONGO_DB || 'wheels_alpes';
const PORT = process.env.PORT || 3000;
const API_KEY = process.env.API_KEY || '';

const app = express();
app.use(cors());
app.use(express.json({ limit: '10mb' }));

let db;

// ---------------------------------------------------------------------------
// Utilidades
// ---------------------------------------------------------------------------
class ErrorNegocio extends Error {
  constructor(status, mensaje) { super(mensaje); this.status = status; }
}

const num = (v, campo) => {
  const n = Number(v);
  if (v === undefined || v === null || v === '' || Number.isNaN(n)) {
    throw new ErrorNegocio(400, `El parámetro ${campo} es obligatorio y numérico`);
  }
  return n;
};

const oid = (id) => {
  if (!ObjectId.isValid(id)) throw new ErrorNegocio(400, 'Id de reseña inválido');
  return new ObjectId(id);
};

// Fechas en hora de Bogotá (-05:00). Acepta 'YYYY-MM-DD'.
const fechaDesde = (s, def) => new Date(`${s || def}T00:00:00-05:00`);
const fechaHasta = (s, def) => new Date(`${s || def}T23:59:59-05:00`);

const calificacionValida = (c) => Number.isInteger(c) && c >= 1 && c <= 5;

// Envoltorio para manejar errores async
const h = (fn) => (req, res) =>
  Promise.resolve(fn(req, res)).catch((e) => {
    if (e.code === 11000) {
      return res.status(409).json({ ok: false, mensaje: 'Registro duplicado: ya existe para ese recorrido' });
    }
    if (e.code === 121) {
      return res.status(400).json({ ok: false, mensaje: 'El documento no cumple el esquema de validación', detalle: e.errInfo });
    }
    const status = e.status || 500;
    if (status === 500) console.error(e);
    res.status(status).json({ ok: false, mensaje: e.message });
  });

// Seguridad mínima: llave en header (las consultas públicas de RF4 quedan abiertas)
app.use('/api', (req, res, next) => {
  const publico = req.method === 'GET' && /^\/conductores\/\d+\/resenas$/.test(req.path);
  if (!API_KEY || publico || req.get('x-api-key') === API_KEY) return next();
  res.status(401).json({ ok: false, mensaje: 'API key inválida' });
});

/**
 * Recalcula la reputación precalculada que vive embebida en usuarios (R10).
 * Si el esquema de validación de usuarios no admite estos campos, se registra
 * la advertencia y NO se bloquea la operación principal.
 */
async function recalcularReputacionConductor(doc) {
  try {
    const [r] = await db.collection('resenas').aggregate([
      { $match: { 'conductor.documento_identidad': doc } },
      { $group: {
          _id: null,
          promedio: { $avg: { $cond: [{ $ne: ['$estado', 'ELIMINADA'] }, '$calificacion', null] } },
          suma: { $sum: { $cond: [{ $ne: ['$estado', 'ELIMINADA'] }, '$calificacion', 0] } },
          total_resenas: { $sum: { $cond: [{ $ne: ['$estado', 'ELIMINADA'] }, 1, 0] } },
          total_respondidas: { $sum: { $cond: [{ $and: [{ $ne: ['$estado', 'ELIMINADA'] }, { $gt: ['$respuesta', null] }] }, 1, 0] } },
          total_eliminadas: { $sum: { $cond: [{ $eq: ['$estado', 'ELIMINADA'] }, 1, 0] } }
      } }
    ]).toArray();
    await db.collection('usuarios').updateOne(
      { _id: doc },
      { $set: { reputacion_conductor: {
          promedio: r && r.promedio != null ? Math.round(r.promedio * 100) / 100 : 0,
          total_resenas: r ? r.total_resenas : 0,
          suma_calificaciones: r ? r.suma : 0,
          total_respondidas: r ? r.total_respondidas : 0,
          total_eliminadas: r ? r.total_eliminadas : 0
      } } }
    );
  } catch (e) {
    console.warn('No se pudo actualizar reputacion_conductor:', e.message);
  }
}

async function recalcularReputacionPasajero(doc) {
  try {
    const [r] = await db.collection('calificaciones_pasajeros').aggregate([
      { $match: { 'pasajero.documento_identidad': doc } },
      { $group: { _id: null, promedio: { $avg: '$puntuacion' }, suma: { $sum: '$puntuacion' }, total: { $sum: 1 } } }
    ]).toArray();
    const escritas = await db.collection('resenas').countDocuments({ 'pasajero.documento_identidad': doc });
    await db.collection('usuarios').updateOne(
      { _id: doc },
      { $set: { reputacion_pasajero: {
          total_calificaciones: r ? r.total : 0,
          suma_calificaciones: r ? r.suma : 0,
          promedio: r ? Math.round(r.promedio * 100) / 100 : 0,
          total_resenas_escritas: escritas
      } } }
    );
  } catch (e) {
    console.warn('No se pudo actualizar reputacion_pasajero:', e.message);
  }
}

async function obtenerResena(id) {
  const r = await db.collection('resenas').findOne({ _id: oid(id) });
  if (!r) throw new ErrorNegocio(404, 'La reseña no existe');
  return r;
}

// ---------------------------------------------------------------------------
// Catálogos (listas de valores para APEX)
// ---------------------------------------------------------------------------
app.get('/api/catalogos/conductores', h(async (req, res) => {
  const filas = await db.collection('usuarios')
    .find({ roles: 'CONDUCTOR' }, { projection: { nombre: 1, apellido: 1, universidad: 1 } })
    .sort({ nombre: 1 }).toArray();
  res.json({ items: filas.map(u => ({
    documento_identidad: u._id,
    nombre: [u.nombre, u.apellido].filter(Boolean).join(' '),
    universidad: u.universidad
  })) });
}));

app.get('/api/catalogos/universidades', h(async (req, res) => {
  const u = await db.collection('usuarios').distinct('universidad');
  res.json({ items: u.filter(Boolean).sort().map(x => ({ universidad: x })) });
}));

app.get('/api/catalogos/zonas', h(async (req, res) => {
  const z = await db.collection('viajes').distinct('localidad_origen.nombre');
  res.json({ items: z.filter(Boolean).sort().map(x => ({ zona: x })) });
}));

// ---------------------------------------------------------------------------
// PASAJERO
// ---------------------------------------------------------------------------

// Apoyo RF1: recorridos completados del pasajero que aún no ha reseñado
app.get('/api/pasajeros/:doc/viajes-por-resenar', h(async (req, res) => {
  const doc = num(req.params.doc, 'documento');
  const filas = await db.collection('viajes').aggregate([
    { $match: { estado_viaje: 'COMPLETADO', 'pasajeros.documento_identidad': doc } },
    { $lookup: {
        from: 'resenas',
        let: { v: '$_id' },
        pipeline: [{ $match: { $expr: { $and: [
          { $eq: ['$id_viaje', '$$v'] },
          { $eq: ['$pasajero.documento_identidad', doc] }
        ] } } }],
        as: 'ya'
    } },
    { $match: { ya: { $size: 0 } } },
    { $sort: { hora_salida: -1 } },
    { $project: {
        _id: 0, id_viaje: '$_id', hora_salida: 1,
        conductor_doc: '$conductor.documento_identidad',
        conductor_nombre: '$conductor.nombre',
        origen: '$localidad_origen.nombre'
    } }
  ]).toArray();
  res.json({ items: filas });
}));

// RF1 – Crear reseña asociada al conductor
app.post('/api/resenas', h(async (req, res) => {
  const idViaje = num(req.body.id_viaje, 'id_viaje');
  const pasajeroDoc = num(req.body.pasajero_doc, 'pasajero_doc');
  const calificacion = Number(req.body.calificacion);
  const comentario = (req.body.comentario || '').trim();

  if (!calificacionValida(calificacion)) throw new ErrorNegocio(400, 'La calificación debe ser un entero de 1 a 5');
  if (!comentario) throw new ErrorNegocio(400, 'El comentario es obligatorio');

  // Regla: recorrido COMPLETADO en el que ambos participaron
  const viaje = await db.collection('viajes').findOne({
    _id: idViaje, estado_viaje: 'COMPLETADO', 'pasajeros.documento_identidad': pasajeroDoc
  });
  if (!viaje) throw new ErrorNegocio(422, 'No existe un recorrido completado en el que el pasajero haya participado');

  // Regla: no ha reseñado ese recorrido (también lo garantiza el índice único viaje+pasajero)
  const existe = await db.collection('resenas').findOne({ id_viaje: idViaje, 'pasajero.documento_identidad': pasajeroDoc });
  if (existe) throw new ErrorNegocio(409, 'El pasajero ya reseñó este recorrido');

  const pasajero = viaje.pasajeros.find(p => p.documento_identidad === pasajeroDoc);
  const nueva = {
    id_viaje: idViaje,
    conductor: { documento_identidad: viaje.conductor.documento_identidad, nombre: viaje.conductor.nombre },
    pasajero: { documento_identidad: pasajeroDoc, nombre: pasajero.nombre },
    calificacion,
    comentario,
    estado: 'PUBLICADA',
    votos_utiles: 0,
    fecha_creacion: new Date()
  };
  const r = await db.collection('resenas').insertOne(nueva);
  await recalcularReputacionConductor(viaje.conductor.documento_identidad);
  await recalcularReputacionPasajero(pasajeroDoc);
  res.status(201).json({ ok: true, mensaje: 'Reseña creada', id: r.insertedId.toString() });
}));

// Apoyo RF2/RF7/RF8: detalle de una reseña (para precargar formularios modales en APEX)
app.get('/api/resenas/:id', h(async (req, res) => {
  const r = await obtenerResena(req.params.id);
  res.json({ items: [{
    id: r._id.toString(), id_viaje: r.id_viaje,
    conductor_doc: r.conductor.documento_identidad, conductor: r.conductor.nombre,
    pasajero_doc: r.pasajero.documento_identidad, pasajero: r.pasajero.nombre,
    calificacion: r.calificacion, comentario: r.comentario, estado: r.estado,
    fecha_creacion: r.fecha_creacion, votos_utiles: r.votos_utiles || 0,
    respuesta: r.respuesta ? r.respuesta.texto : null,
    eliminada_por: r.eliminacion ? r.eliminacion.por : null
  }] });
}));

// RF2 – Editar reseña (texto y calificación) si no fue eliminada por el conductor
app.put('/api/resenas/:id', h(async (req, res) => {
  const pasajeroDoc = num(req.body.pasajero_doc, 'pasajero_doc');
  const r = await obtenerResena(req.params.id);
  if (r.pasajero.documento_identidad !== pasajeroDoc) throw new ErrorNegocio(403, 'Solo el autor puede editar la reseña');
  if (r.estado === 'ELIMINADA') {
    const por = r.eliminacion && r.eliminacion.por === 'CONDUCTOR' ? ' por el conductor' : '';
    throw new ErrorNegocio(422, `La reseña fue eliminada${por} y ya no se puede editar`);
  }
  const set = { fecha_edicion: new Date() };
  if (req.body.calificacion !== undefined && req.body.calificacion !== '') {
    const c = Number(req.body.calificacion);
    if (!calificacionValida(c)) throw new ErrorNegocio(400, 'La calificación debe ser un entero de 1 a 5');
    set.calificacion = c;
  }
  if (req.body.comentario !== undefined) {
    const t = String(req.body.comentario).trim();
    if (!t) throw new ErrorNegocio(400, 'El comentario no puede quedar vacío');
    set.comentario = t;
  }
  // El filtro repite la condición para evitar carreras con RF8
  const u = await db.collection('resenas').updateOne({ _id: r._id, estado: { $ne: 'ELIMINADA' } }, { $set: set });
  if (!u.matchedCount) throw new ErrorNegocio(422, 'La reseña ya no se puede editar');
  await recalcularReputacionConductor(r.conductor.documento_identidad);
  res.json({ ok: true, mensaje: 'Reseña actualizada' });
}));

// RF3 – Pasajero elimina su reseña (eliminación lógica: sale del perfil público)
app.post('/api/resenas/:id/eliminar-pasajero', h(async (req, res) => {
  const pasajeroDoc = num(req.body.pasajero_doc, 'pasajero_doc');
  const r = await obtenerResena(req.params.id);
  if (r.pasajero.documento_identidad !== pasajeroDoc) throw new ErrorNegocio(403, 'Solo el autor puede eliminar la reseña');
  if (r.estado === 'ELIMINADA') throw new ErrorNegocio(422, 'La reseña ya estaba eliminada');
  await db.collection('resenas').updateOne(
    { _id: r._id },
    { $set: { estado: 'ELIMINADA', eliminacion: { por: 'PASAJERO', fecha: new Date() } } }
  );
  await recalcularReputacionConductor(r.conductor.documento_identidad);
  res.json({ ok: true, mensaje: 'Reseña eliminada' });
}));

// RF4 – Reseñas publicadas de un conductor (público), por fecha o utilidad, paginadas
app.get('/api/conductores/:doc/resenas', h(async (req, res) => {
  const doc = num(req.params.doc, 'documento');
  const orden = req.query.orden === 'utilidad'
    ? { votos_utiles: -1, fecha_creacion: -1 }
    : { fecha_creacion: -1 };
  const tam = Math.min(Math.max(parseInt(req.query.tam || '5', 10), 1), 50);
  const pagina = Math.max(parseInt(req.query.pagina || '1', 10), 1);
  const filtro = { 'conductor.documento_identidad': doc, estado: { $ne: 'ELIMINADA' } };

  const [total, resumen, items] = await Promise.all([
    db.collection('resenas').countDocuments(filtro),
    db.collection('resenas').aggregate([{ $match: filtro }, { $group: { _id: null, p: { $avg: '$calificacion' } } }]).toArray(),
    db.collection('resenas').find(filtro).sort(orden).skip((pagina - 1) * tam).limit(tam).toArray()
  ]);
  res.json({
    total,
    pagina,
    paginas: Math.ceil(total / tam),
    promedio: resumen[0] ? Math.round(resumen[0].p * 100) / 100 : null,
    items: items.map(r => ({
      id: r._id.toString(),
      fecha_creacion: r.fecha_creacion,
      calificacion: r.calificacion,
      comentario: r.comentario,
      pasajero: r.pasajero.nombre,
      votos_utiles: r.votos_utiles || 0,
      destacada: r.estado === 'DESTACADA' ? 'Sí' : 'No',
      respuesta: r.respuesta ? r.respuesta.texto : null,
      fecha_respuesta: r.respuesta ? r.respuesta.fecha_creacion : null
    }))
  });
}));

// Apoyo RF4 (orden por utilidad): marcar una reseña como útil
app.post('/api/resenas/:id/util', h(async (req, res) => {
  const u = await db.collection('resenas').updateOne(
    { _id: oid(req.params.id), estado: { $ne: 'ELIMINADA' } },
    { $inc: { votos_utiles: 1 } }
  );
  if (!u.matchedCount) throw new ErrorNegocio(404, 'La reseña no existe o fue eliminada');
  res.json({ ok: true, mensaje: 'Voto registrado' });
}));

// RF5 – Historial de reseñas escritas por el pasajero
app.get('/api/pasajeros/:doc/resenas', h(async (req, res) => {
  const doc = num(req.params.doc, 'documento');
  const items = await db.collection('resenas')
    .find({ 'pasajero.documento_identidad': doc })
    .sort({ fecha_creacion: -1 }).toArray();
  res.json({ items: items.map(r => ({
    id: r._id.toString(),
    id_viaje: r.id_viaje,
    conductor: r.conductor.nombre,
    fecha_creacion: r.fecha_creacion,
    fecha_edicion: r.fecha_edicion || null,
    calificacion: r.calificacion,
    comentario: r.comentario,
    estado: r.estado === 'ELIMINADA' ? 'ELIMINADA' : 'PUBLICADA',
    eliminada_por: r.eliminacion ? r.eliminacion.por : null,
    recibio_respuesta: r.respuesta ? 'Sí' : 'No',
    respuesta: r.respuesta ? r.respuesta.texto : null,
    editable: r.estado === 'ELIMINADA' ? 'N' : 'S'
  })) });
}));

// Perfil público del pasajero (visibilidad de RF6)
app.get('/api/pasajeros/:doc/calificaciones', h(async (req, res) => {
  const doc = num(req.params.doc, 'documento');
  const items = await db.collection('calificaciones_pasajeros')
    .find({ 'pasajero.documento_identidad': doc }).sort({ fecha_creacion: -1 }).toArray();
  const prom = items.length ? items.reduce((s, c) => s + c.puntuacion, 0) / items.length : null;
  res.json({
    total: items.length,
    promedio: prom ? Math.round(prom * 100) / 100 : null,
    items: items.map(c => ({
      id_viaje: c.id_viaje, conductor: c.conductor.nombre,
      puntuacion: c.puntuacion, comentario: c.comentario || null, fecha_creacion: c.fecha_creacion
    }))
  });
}));

// ---------------------------------------------------------------------------
// CONDUCTOR
// ---------------------------------------------------------------------------

// Apoyo RF6: pares (viaje, pasajero) de recorridos completados aún sin calificar
app.get('/api/conductores/:doc/pasajeros-por-calificar', h(async (req, res) => {
  const doc = num(req.params.doc, 'documento');
  const filas = await db.collection('viajes').aggregate([
    { $match: { estado_viaje: 'COMPLETADO', 'conductor.documento_identidad': doc } },
    { $unwind: '$pasajeros' },
    { $lookup: {
        from: 'calificaciones_pasajeros',
        let: { v: '$_id', p: '$pasajeros.documento_identidad' },
        pipeline: [{ $match: { $expr: { $and: [
          { $eq: ['$id_viaje', '$$v'] }, { $eq: ['$pasajero.documento_identidad', '$$p'] }
        ] } } }],
        as: 'ya'
    } },
    { $match: { ya: { $size: 0 } } },
    { $sort: { hora_salida: -1 } },
    { $project: {
        _id: 0, id_viaje: '$_id', hora_salida: 1,
        pasajero_doc: '$pasajeros.documento_identidad',
        pasajero_nombre: '$pasajeros.nombre',
        clave: { $concat: [{ $toString: '$_id' }, '-', { $toString: '$pasajeros.documento_identidad' }] }
    } }
  ]).toArray();
  res.json({ items: filas });
}));

// RF6 – Calificar pasajero
app.post('/api/calificaciones', h(async (req, res) => {
  const idViaje = num(req.body.id_viaje, 'id_viaje');
  const conductorDoc = num(req.body.conductor_doc, 'conductor_doc');
  const pasajeroDoc = num(req.body.pasajero_doc, 'pasajero_doc');
  const puntuacion = Number(req.body.puntuacion);
  const comentario = (req.body.comentario || '').trim();

  if (!calificacionValida(puntuacion)) throw new ErrorNegocio(400, 'La puntuación debe ser un entero de 1 a 5');

  const viaje = await db.collection('viajes').findOne({
    _id: idViaje, estado_viaje: 'COMPLETADO',
    'conductor.documento_identidad': conductorDoc,
    'pasajeros.documento_identidad': pasajeroDoc
  });
  if (!viaje) throw new ErrorNegocio(422, 'No existe un recorrido completado en el que ambos hayan participado');

  const existe = await db.collection('calificaciones_pasajeros').findOne({ id_viaje: idViaje, 'pasajero.documento_identidad': pasajeroDoc });
  if (existe) throw new ErrorNegocio(409, 'Ya calificó a este pasajero en este recorrido');

  const pasajero = viaje.pasajeros.find(p => p.documento_identidad === pasajeroDoc);
  const doc = {
    id_viaje: idViaje,
    conductor: { documento_identidad: conductorDoc, nombre: viaje.conductor.nombre },
    pasajero: { documento_identidad: pasajeroDoc, nombre: pasajero.nombre },
    puntuacion,
    fecha_creacion: new Date()
  };
  if (comentario) doc.comentario = comentario; // opcional: si no hay, el campo no existe
  await db.collection('calificaciones_pasajeros').insertOne(doc);
  await recalcularReputacionPasajero(pasajeroDoc);
  res.status(201).json({ ok: true, mensaje: 'Calificación registrada' });
}));

// RF7 – Responder (o editar respuesta) públicamente
app.put('/api/resenas/:id/respuesta', h(async (req, res) => {
  const conductorDoc = num(req.body.conductor_doc, 'conductor_doc');
  const texto = (req.body.texto || '').trim();
  if (!texto) throw new ErrorNegocio(400, 'El texto de la respuesta es obligatorio');
  const r = await obtenerResena(req.params.id);
  if (r.conductor.documento_identidad !== conductorDoc) throw new ErrorNegocio(403, 'La reseña no pertenece a su perfil');
  if (r.estado === 'ELIMINADA') throw new ErrorNegocio(422, 'No se puede responder una reseña eliminada');
  const ahora = new Date();
  const respuesta = r.respuesta
    ? { texto, fecha_creacion: r.respuesta.fecha_creacion || ahora, fecha_edicion: ahora }
    : { texto, fecha_creacion: ahora };
  await db.collection('resenas').updateOne({ _id: r._id }, { $set: { respuesta } });
  await recalcularReputacionConductor(conductorDoc);
  res.json({ ok: true, mensaje: r.respuesta ? 'Respuesta actualizada' : 'Respuesta publicada' });
}));

// Apoyo RF9 (estado DESTACADA): el conductor destaca / quita destacado
app.put('/api/resenas/:id/destacar', h(async (req, res) => {
  const conductorDoc = num(req.body.conductor_doc, 'conductor_doc');
  const destacar = String(req.body.destacada).toUpperCase() === 'S' || req.body.destacada === true;
  const r = await obtenerResena(req.params.id);
  if (r.conductor.documento_identidad !== conductorDoc) throw new ErrorNegocio(403, 'La reseña no pertenece a su perfil');
  if (r.estado === 'ELIMINADA') throw new ErrorNegocio(422, 'No se puede destacar una reseña eliminada');
  await db.collection('resenas').updateOne({ _id: r._id }, { $set: { estado: destacar ? 'DESTACADA' : 'PUBLICADA' } });
  res.json({ ok: true, mensaje: destacar ? 'Reseña destacada' : 'Reseña sin destacar' });
}));

// RF8 – Conductor elimina reseña por violar políticas (queda marca de tiempo)
app.post('/api/resenas/:id/eliminar-conductor', h(async (req, res) => {
  const conductorDoc = num(req.body.conductor_doc, 'conductor_doc');
  const motivo = (req.body.motivo || 'Viola las políticas de convivencia digital').trim();
  const r = await obtenerResena(req.params.id);
  if (r.conductor.documento_identidad !== conductorDoc) throw new ErrorNegocio(403, 'La reseña no pertenece a su perfil');
  if (r.estado === 'ELIMINADA') throw new ErrorNegocio(422, 'La reseña ya estaba eliminada');
  // estado + eliminacion en la MISMA operación (atomicidad del documento)
  await db.collection('resenas').updateOne(
    { _id: r._id },
    { $set: { estado: 'ELIMINADA', eliminacion: { por: 'CONDUCTOR', motivo, fecha: new Date() } } }
  );
  await recalcularReputacionConductor(conductorDoc);
  res.json({ ok: true, mensaje: 'Reseña eliminada del perfil' });
}));

// RF9 – Historial de reseñas recibidas por el conductor (orden por fecha o calificación)
app.get('/api/conductores/:doc/resenas-recibidas', h(async (req, res) => {
  const doc = num(req.params.doc, 'documento');
  const orden = req.query.orden === 'calificacion'
    ? { calificacion: -1, fecha_creacion: -1 }
    : { fecha_creacion: -1 };
  const items = await db.collection('resenas')
    .find({ 'conductor.documento_identidad': doc }).sort(orden).toArray();
  res.json({ items: items.map(r => ({
    id: r._id.toString(),
    id_viaje: r.id_viaje,
    pasajero: r.pasajero.nombre,
    fecha_creacion: r.fecha_creacion,
    calificacion: r.calificacion,
    comentario: r.comentario,
    estado: r.estado,
    respondida: r.respuesta ? 'Sí' : 'No',
    respuesta: r.respuesta ? r.respuesta.texto : null,
    fecha_eliminacion: r.eliminacion ? r.eliminacion.fecha : null,
    eliminada_por: r.eliminacion ? r.eliminacion.por : null
  })) });
}));

// ---------------------------------------------------------------------------
// CONSULTAS (RFC) Y ANALÍTICA (RFA) – mismas agregaciones del punto 4, parametrizadas
// ---------------------------------------------------------------------------

// RFC1 – Top 10 conductores por calificación promedio en un período (filtro opcional por zona)
app.get('/api/rfc1', h(async (req, res) => {
  const desde = fechaDesde(req.query.desde, '2026-01-01');
  const hasta = fechaHasta(req.query.hasta, '2026-12-31');
  const zona = req.query.zona || null;
  const minResenas = parseInt(req.query.min_resenas || '1', 10);
  const filtroZona = zona ? { $eq: zona } : { $ne: null };

  const items = await db.collection('resenas').aggregate([
    { $match: { estado: { $ne: 'ELIMINADA' }, fecha_creacion: { $gte: desde, $lte: hasta } } },
    { $lookup: { from: 'viajes', localField: 'id_viaje', foreignField: '_id', as: 'v' } },
    { $unwind: '$v' },
    { $match: { 'v.localidad_origen.nombre': filtroZona } },
    { $group: {
        _id: '$conductor.documento_identidad',
        nombre: { $first: '$conductor.nombre' },
        calificacion_promedio: { $avg: '$calificacion' },
        total_resenas: { $sum: 1 }
    } },
    { $match: { total_resenas: { $gte: minResenas } } },
    { $sort: { calificacion_promedio: -1, total_resenas: -1 } },
    { $limit: 10 },
    { $lookup: {
        from: 'viajes',
        let: { c: '$_id' },
        pipeline: [{ $match: { $expr: { $and: [
          { $eq: ['$conductor.documento_identidad', '$$c'] },
          { $eq: ['$estado_viaje', 'COMPLETADO'] },
          { $gte: ['$hora_salida', desde] }, { $lte: ['$hora_salida', hasta] }
        ] } } },
        ...(zona ? [{ $match: { 'localidad_origen.nombre': zona } }] : []),
        { $count: 'n' }],
        as: 'vc'
    } },
    { $project: {
        _id: 0, documento_identidad: '$_id', nombre: 1,
        calificacion_promedio: { $round: ['$calificacion_promedio', 2] },
        total_resenas: 1,
        viajes_completados: { $ifNull: [{ $first: '$vc.n' }, 0] }
    } },
    { $sort: { calificacion_promedio: -1, total_resenas: -1 } }
  ]).toArray();
  res.json({ items: items.map((x, i) => ({ puesto: i + 1, ...x })) });
}));

// RFC2 – Evolución mensual de la calificación de un conductor en un año
app.get('/api/rfc2', h(async (req, res) => {
  const doc = num(req.query.conductor, 'conductor');
  const anio = parseInt(req.query.anio || '2026', 10);
  const filas = await db.collection('resenas').aggregate([
    { $match: {
        'conductor.documento_identidad': doc,
        estado: { $ne: 'ELIMINADA' },
        fecha_creacion: { $gte: fechaDesde(`${anio}-01-01`), $lte: fechaHasta(`${anio}-12-31`) }
    } },
    { $group: {
        _id: { $month: { date: '$fecha_creacion', timezone: '-05:00' } },
        promedio: { $avg: '$calificacion' },
        total_resenas: { $sum: 1 }
    } },
    { $sort: { _id: 1 } }
  ]).toArray();
  const meses = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
  // Se devuelven los 12 meses para que la gráfica muestre los vacíos
  const items = meses.map((m, i) => {
    const f = filas.find(x => x._id === i + 1);
    return {
      mes_num: i + 1, mes: m,
      promedio: f ? Math.round(f.promedio * 100) / 100 : null,
      total_resenas: f ? f.total_resenas : 0
    };
  });
  // Tendencia: diferencia entre el último y el primer mes con datos
  const conDatos = items.filter(x => x.promedio != null);
  const tendencia = conDatos.length >= 2
    ? Math.round((conDatos[conDatos.length - 1].promedio - conDatos[0].promedio) * 100) / 100
    : 0;
  res.json({ anio, tendencia, items });
}));

// RFC3 – Comparativo de conductores activos de una universidad vs promedio zonal
app.get('/api/rfc3', h(async (req, res) => {
  const universidad = req.query.universidad;
  if (!universidad) throw new ErrorNegocio(400, 'El parámetro universidad es obligatorio');

  // Promedio por zona (localidad de origen) sobre todas las reseñas vigentes
  const zonas = await db.collection('resenas').aggregate([
    { $match: { estado: { $ne: 'ELIMINADA' } } },
    { $lookup: { from: 'viajes', localField: 'id_viaje', foreignField: '_id', as: 'v' } },
    { $unwind: '$v' },
    { $group: { _id: '$v.localidad_origen.nombre', promedio_zonal: { $avg: '$calificacion' } } }
  ]).toArray();
  const promZona = Object.fromEntries(zonas.map(z => [z._id, z.promedio_zonal]));

  const items = await db.collection('usuarios').aggregate([
    { $match: { universidad, roles: 'CONDUCTOR' } },
    { $lookup: {
        from: 'resenas',
        let: { c: '$_id' },
        pipeline: [{ $match: { $expr: { $and: [
          { $eq: ['$conductor.documento_identidad', '$$c'] }, { $ne: ['$estado', 'ELIMINADA'] }
        ] } } }],
        as: 'r'
    } },
    { $lookup: {
        from: 'viajes',
        let: { c: '$_id' },
        pipeline: [
          { $match: { $expr: { $and: [{ $eq: ['$conductor.documento_identidad', '$$c'] }, { $eq: ['$estado_viaje', 'COMPLETADO'] }] } } },
          { $group: { _id: '$localidad_origen.nombre', n: { $sum: 1 } } },
          { $sort: { n: -1, _id: 1 } }
        ],
        as: 'z'
    } },
    // Conductor activo = tiene al menos un viaje completado
    { $match: { 'z.0': { $exists: true } } },
    { $project: {
        _id: 0,
        documento_identidad: '$_id',
        nombre: { $trim: { input: { $concat: ['$nombre', ' ', { $ifNull: ['$apellido', ''] }] } } },
        total_resenas: { $size: '$r' },
        calificacion_promedio: { $avg: '$r.calificacion' },
        respondidas: { $size: { $filter: { input: '$r', cond: { $gt: ['$$this.respuesta', null] } } } },
        zona_principal: { $first: '$z._id' },
        viajes_completados: { $sum: '$z.n' }
    } }
  ]).toArray();

  res.json({ universidad, items: items.map(x => {
    const pz = promZona[x.zona_principal];
    const prom = x.calificacion_promedio;
    return {
      documento_identidad: x.documento_identidad,
      nombre: x.nombre,
      calificacion_promedio: prom != null ? Math.round(prom * 100) / 100 : null,
      total_resenas: x.total_resenas,
      pct_con_respuesta: x.total_resenas ? Math.round((x.respondidas / x.total_resenas) * 1000) / 10 : 0,
      zona_principal: x.zona_principal,
      viajes_completados: x.viajes_completados,
      promedio_zonal: pz != null ? Math.round(pz * 100) / 100 : null,
      por_debajo_promedio_zonal: prom != null && pz != null && prom < pz ? 'Sí' : 'No'
    };
  }).sort((a, b) => (b.calificacion_promedio || 0) - (a.calificacion_promedio || 0)) });
}));

// RFA1 – Tablero de reputación del conductor (filtrable por rango de fechas)
app.get('/api/rfa1', h(async (req, res) => {
  const doc = num(req.query.conductor, 'conductor');
  const desde = fechaDesde(req.query.desde, '2025-01-01');
  const hasta = fechaHasta(req.query.hasta, '2026-12-31');
  const [r] = await db.collection('resenas').aggregate([
    { $match: { 'conductor.documento_identidad': doc, fecha_creacion: { $gte: desde, $lte: hasta } } },
    { $facet: {
        kpis: [{ $group: {
          _id: null,
          nombre: { $first: '$conductor.nombre' },
          total_recibidas: { $sum: 1 },
          vigentes: { $sum: { $cond: [{ $ne: ['$estado', 'ELIMINADA'] }, 1, 0] } },
          eliminadas: { $sum: { $cond: [{ $eq: ['$estado', 'ELIMINADA'] }, 1, 0] } },
          respondidas: { $sum: { $cond: [{ $gt: ['$respuesta', null] }, 1, 0] } },
          promedio: { $avg: { $cond: [{ $ne: ['$estado', 'ELIMINADA'] }, '$calificacion', null] } }
        } }],
        evolucion: [
          { $match: { estado: { $ne: 'ELIMINADA' } } },
          { $group: {
            _id: { $dateToString: { format: '%Y-%m', date: '$fecha_creacion', timezone: '-05:00' } },
            promedio: { $avg: '$calificacion' }, resenas: { $sum: 1 }
          } },
          { $sort: { _id: 1 } }
        ]
    } }
  ]).toArray();
  const k = r.kpis[0] || { total_recibidas: 0, vigentes: 0, eliminadas: 0, respondidas: 0, promedio: null };
  res.json({
    kpis: [{
      nombre: k.nombre || null,
      calificacion_promedio: k.promedio != null ? Math.round(k.promedio * 100) / 100 : null,
      total_resenas: k.total_recibidas,
      resenas_vigentes: k.vigentes,
      pct_respondidas: k.total_recibidas ? Math.round((k.respondidas / k.total_recibidas) * 1000) / 10 : 0,
      resenas_eliminadas: k.eliminadas
    }],
    evolucion: r.evolucion.map(e => ({ periodo: e._id, promedio: Math.round(e.promedio * 100) / 100, resenas: e.resenas }))
  });
}));

// RFA2 – Tablero de reputación del pasajero (filtrable por rango de fechas)
app.get('/api/rfa2', h(async (req, res) => {
  const doc = num(req.query.pasajero, 'pasajero');
  const desde = fechaDesde(req.query.desde, '2025-01-01');
  const hasta = fechaHasta(req.query.hasta, '2026-12-31');
  const [escritas] = await db.collection('resenas').aggregate([
    { $match: { 'pasajero.documento_identidad': doc, fecha_creacion: { $gte: desde, $lte: hasta } } },
    { $group: {
        _id: null,
        nombre: { $first: '$pasajero.nombre' },
        total_escritas: { $sum: 1 },
        promedio_otorgado: { $avg: '$calificacion' },
        con_respuesta: { $sum: { $cond: [{ $gt: ['$respuesta', null] }, 1, 0] } }
    } }
  ]).toArray();
  const [recibidas] = await db.collection('calificaciones_pasajeros').aggregate([
    { $match: { 'pasajero.documento_identidad': doc, fecha_creacion: { $gte: desde, $lte: hasta } } },
    { $group: { _id: null, nombre: { $first: '$pasajero.nombre' }, total: { $sum: 1 }, promedio: { $avg: '$puntuacion' } } }
  ]).toArray();
  const r2 = (x) => (x != null ? Math.round(x * 100) / 100 : null);
  res.json({ kpis: [{
    nombre: (escritas && escritas.nombre) || (recibidas && recibidas.nombre) || null,
    total_resenas_escritas: escritas ? escritas.total_escritas : 0,
    calificacion_promedio_otorgada: r2(escritas && escritas.promedio_otorgado),
    resenas_con_respuesta: escritas ? escritas.con_respuesta : 0,
    calificaciones_recibidas: recibidas ? recibidas.total : 0,
    calificacion_promedio_recibida: r2(recibidas && recibidas.promedio)
  }] });
}));

// ---------------------------------------------------------------------------
// ESCENARIO DE PRUEBA 2 – Población de MongoDB a partir de los datos REALES de Oracle
// Oracle envía usuarios y viajes COMPLETADOS (con sus pasajeros aceptados); aquí se
// guardan con los mismos identificadores y se generan reseñas y calificaciones de
// prueba con un generador de semilla fija (resultados reproducibles).
// ---------------------------------------------------------------------------
app.post('/api/admin/poblar', h(async (req, res) => {
  const { usuarios = [], viajes = [] } = req.body || {};
  if (!usuarios.length || !viajes.length) throw new ErrorNegocio(400, 'Se requieren usuarios y viajes');

  let semilla = 20261201;
  const rnd = () => {
    semilla |= 0; semilla = (semilla + 0x6D2B79F5) | 0;
    let t = Math.imul(semilla ^ (semilla >>> 15), 1 | semilla);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
  const entre = (a, b) => a + Math.floor(rnd() * (b - a + 1));
  const elegir = (arr) => arr[Math.floor(rnd() * arr.length)];
  const prob = (p) => rnd() < p;
  const BUENOS = ['Viaje puntual y conducción muy segura.', 'Excelente conductor, muy amable durante todo el recorrido.',
    'Carro limpio y buena música, totalmente recomendado.', 'Llegamos a tiempo a clase pese al trancón.',
    'Muy respetuoso de las normas de tránsito.', 'Buena conversación y ruta eficiente.'];
  const REGULARES = ['El viaje estuvo bien, aunque salimos unos minutos tarde.', 'Cumplió con la ruta pero el carro estaba algo desordenado.',
    'Conducción aceptable, frenó brusco un par de veces.', 'Normal, sin novedades importantes.'];
  const MALOS = ['Llegó 20 minutos tarde y no avisó.', 'Manejó muy rápido por la Autopista Norte, me sentí inseguro.',
    'Cambió el punto de encuentro a última hora.', 'Habló por celular mientras conducía.'];
  const RESPUESTAS = ['¡Gracias por tu comentario! Fue un gusto llevarte.', 'Gracias, espero volver a coincidir en otro viaje.',
    'Ofrezco disculpas por el retraso, el tráfico estaba complicado.', 'Tomo nota de tu observación para mejorar.'];
  const COMENT_PASAJERO = ['Muy puntual en el punto de encuentro.', 'Pasajero respetuoso.', 'Llegó tarde al punto de encuentro.', 'Excelente compañía de viaje.'];
  const textoPorCal = (c) => (c >= 4 ? elegir(BUENOS) : c === 3 ? elegir(REGULARES) : elegir(MALOS));
  const calificacionPara = (q) => {
    const x = rnd();
    if (x < q * 0.75) return 5;
    if (x < q) return 4;
    if (x < q + (1 - q) * 0.5) return 3;
    if (x < q + (1 - q) * 0.8) return 2;
    return 1;
  };

  // 1. usuarios
  const docsUsuarios = usuarios.map(u => {
    const d = {
      _id: Number(u.documento_identidad),
      nombre: String(u.nombre || '-').slice(0, 50), apellido: String(u.apellido || '-').slice(0, 50),
      roles: (u.roles || []).length ? u.roles : ['PASAJERO'],
      universidad: String(u.universidad || 'Universidad de los Andes').slice(0, 50),
      fecha_sincronizacion: new Date()
    };
    if (u.correo && /^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(u.correo) && u.correo.length <= 50) d.correo_institucional = u.correo;
    return d;
  });

  // 2. viajes
  const docsViajes = viajes.map(v => ({
    _id: Number(v.id_viaje),
    conductor: { documento_identidad: Number(v.conductor_doc), nombre: v.conductor_nombre },
    placa_vehiculo: v.placa,
    hora_salida: new Date(v.hora_salida),
    hora_llegada: new Date(v.hora_llegada || v.hora_salida),
    estado_viaje: 'COMPLETADO',
    localidad_origen: { id_localidad: Number(v.id_localidad), nombre: v.localidad },
    pasajeros: (v.pasajeros || []).map(p => ({ documento_identidad: Number(p.doc), nombre: p.nombre }))
  })).filter(v => v.pasajeros.length);

  // Perfil de calidad por conductor (ranking claro en RFC1, tendencias en RFC2/RFA1)
  const conductores = [...new Set(docsViajes.map(v => v.conductor.documento_identidad))].sort((a, b) => a - b);
  const sesgos = [0.9, 0.55, 0.8, 0.35, 0.95, 0.6, 0.45, 0.7, 0.85, 0.25, 0.65, 0.88, 0.5, 0.75, 0.4];
  const perfil = Object.fromEntries(conductores.map((c, i) => [c, { i, q: sesgos[i % sesgos.length] }]));
  const t0 = Math.min(...docsViajes.map(v => v.hora_salida.getTime()));
  const t1 = Math.max(...docsViajes.map(v => v.hora_salida.getTime()));
  const calidad = (c, fecha) => {
    const { i, q } = perfil[c];
    const avance = t1 > t0 ? (fecha - t0) / (t1 - t0) : 0;
    if (i % 3 === 0) return Math.min(0.97, q + 0.3 * avance);   // mejora
    if (i % 3 === 1) return Math.max(0.15, q - 0.3 * avance);   // empeora
    return q;
  };

  // 3. resenas y 4. calificaciones_pasajeros
  const ahora = Date.now();
  const resenas = [], calificaciones = [];
  docsViajes.forEach(v => {
    const c = v.conductor.documento_identidad;
    v.pasajeros.forEach(p => {
      const fRes = new Date(v.hora_llegada.getTime() + entre(1, 48) * 3600000);
      if (prob(0.85) && fRes.getTime() < ahora) {
        const cal = calificacionPara(calidad(c, fRes.getTime()));
        const r = {
          id_viaje: v._id, conductor: v.conductor, pasajero: p, calificacion: cal,
          comentario: textoPorCal(cal), estado: 'PUBLICADA',
          votos_utiles: entre(0, cal <= 2 ? 25 : 12), fecha_creacion: fRes
        };
        if (prob(0.15)) r.fecha_edicion = new Date(fRes.getTime() + entre(1, 72) * 3600000);
        if (prob(0.25 + perfil[c].q * 0.5)) {
          r.respuesta = { texto: cal <= 2 ? RESPUESTAS[2 + entre(0, 1)] : RESPUESTAS[entre(0, 1)],
                          fecha_creacion: new Date(fRes.getTime() + entre(2, 96) * 3600000) };
        }
        const x = rnd();
        if (x < 0.03) {
          r.estado = 'ELIMINADA';
          r.eliminacion = { por: 'PASAJERO', fecha: new Date(fRes.getTime() + entre(24, 240) * 3600000) };
        } else if (x < 0.08 && cal <= 2) {
          r.estado = 'ELIMINADA';
          r.eliminacion = { por: 'CONDUCTOR', motivo: 'Viola las políticas de convivencia digital',
                            fecha: new Date(fRes.getTime() + entre(24, 240) * 3600000) };
        } else if (x > 0.92 && cal === 5) {
          r.estado = 'DESTACADA';
        }
        resenas.push(r);
      }
      if (prob(0.8) && fRes.getTime() < ahora) {
        const k = { id_viaje: v._id, conductor: v.conductor, pasajero: p,
          puntuacion: prob(0.7) ? 5 : entre(2, 4),
          fecha_creacion: new Date(v.hora_llegada.getTime() + entre(1, 24) * 3600000) };
        if (prob(0.4)) k.comentario = elegir(COMENT_PASAJERO);
        calificaciones.push(k);
      }
    });
  });

  // Inserción (borra solo documentos; validadores e índices se conservan)
  const resultado = {};
  for (const [col, docs] of [['usuarios', docsUsuarios], ['viajes', docsViajes], ['resenas', resenas], ['calificaciones_pasajeros', calificaciones]]) {
    await db.collection(col).deleteMany({});
    try {
      const r = await db.collection(col).insertMany(docs, { ordered: false });
      resultado[col] = { insertados: r.insertedCount, rechazados: 0 };
    } catch (e) {
      const errs = e.writeErrors || [];
      resultado[col] = {
        insertados: e.result ? (e.result.insertedCount ?? e.result.nInserted) : (e.insertedCount || 0),
        rechazados: errs.length,
        ejemplo_error: errs[0] ? JSON.stringify((errs[0].err && errs[0].err.errInfo) || errs[0].errInfo || errs[0].errmsg).slice(0, 3000) : e.message
      };
    }
  }
  for (const c of conductores) await recalcularReputacionConductor(c);
  const pas = [...new Set([...calificaciones, ...resenas].map(k => k.pasajero.documento_identidad))];
  for (const p of pas) await recalcularReputacionPasajero(p);

  const porEstado = await db.collection('resenas').aggregate([{ $group: { _id: '$estado', n: { $sum: 1 } } }]).toArray();
  res.json({ ok: true, mensaje: 'Población terminada', resultado, resenas_por_estado: porEstado });
}));

// Consulta de los esquemas de validación vigentes y un documento de ejemplo por colección
app.get('/api/admin/esquemas', h(async (req, res) => {
  const cols = await db.listCollections().toArray();
  const out = {};
  for (const c of cols) {
    out[c.name] = {
      validator: c.options && c.options.validator,
      ejemplo: await db.collection(c.name).findOne({}),
      indices: await db.collection(c.name).indexes()
    };
  }
  res.json(out);
}));

app.get('/', (req, res) => res.json({ ok: true, servicio: 'Wheels Alpes – API reseñas', db: MONGO_DB, version: 4 }));

// ---------------------------------------------------------------------------
(async () => {
  const client = new MongoClient(MONGO_URI);
  await client.connect();
  db = client.db(MONGO_DB);
  app.listen(PORT, () => console.log(`API Wheels Alpes escuchando en http://localhost:${PORT} (BD ${MONGO_DB})`));
})().catch((e) => { console.error('No fue posible conectar a MongoDB:', e.message); process.exit(1); });
