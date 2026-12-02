// =============================================================================
// Wheels Alpes – Entrega 3 NoSQL – Punto 6, Escenario de prueba 1
// RF1 y RF2: intentar insertar / actualizar documentos de "resenas" que NO
// cumplen el esquema de validación ($jsonSchema). Todos deben ser RECHAZADOS
// por MongoDB con el código 121 (DocumentValidationFailure) o 11000 (índice único).
//
// Ejecución:  mongosh "<URI>/wheels_alpes" --file escenario1_validacion_RF1_RF2.js
// =============================================================================
db = db.getSiblingDB('wheels_alpes');

// 0. Verificar que la colección tiene validador activo
const info = db.getCollectionInfos({ name: 'resenas' })[0];
if (!info || !info.options || !info.options.validator) {
  print('ERROR: la colección resenas no tiene esquema de validación. Ejecute primero el script del punto 1d.');
  quit(1);
}
print(`Validador de resenas: validationLevel=${info.options.validationLevel || 'strict'}, validationAction=${info.options.validationAction || 'error'}\n`);

// Documento base VÁLIDO (se usa un id_viaje alto para no chocar con datos reales)
const ID_VIAJE_PRUEBA = NumberInt(999001);   // el esquema exige int/long
const base = () => ({
  id_viaje: ID_VIAJE_PRUEBA,
  conductor: { documento_identidad: 1010000001, nombre: 'Laura Gómez' },
  pasajero: { documento_identidad: 1020000001, nombre: 'Sofía Martínez' },
  calificacion: NumberInt(5),          // mongosh usa double por defecto; el esquema exige int
  comentario: 'Viaje puntual y conducción muy segura.',
  estado: 'PUBLICADA',
  votos_utiles: NumberInt(0),
  fecha_creacion: new Date()
});

let ok = 0, fallos = 0;
function probar(descripcion, esperado, accion) {
  let obtenido, detalle = '';
  try {
    accion();
    obtenido = 'ACEPTADO';
  } catch (e) {
    obtenido = 'RECHAZADO';
    detalle = ` (${e.code} ${e.code === 121 ? 'DocumentValidationFailure' : e.code === 11000 ? 'llave duplicada' : e.codeName || e.message})`;
  }
  const paso = obtenido === esperado;
  paso ? ok++ : fallos++;
  print(`${paso ? 'OK  ' : 'FALLA'} | esperado ${esperado.padEnd(9)} | ${(obtenido + detalle).padEnd(45)} | ${descripcion}`);
}
const ins = (d) => db.resenas.insertOne(d);

// Limpieza previa por si quedó basura de otra ejecución
db.resenas.deleteMany({ id_viaje: ID_VIAJE_PRUEBA });

print('------------------------------ RF1: crear reseña ------------------------------');
probar('RF1: reseña válida (control positivo)', 'ACEPTADO', () => ins(base()));

probar('RF1: calificación 6 (fuera de 1..5)', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, calificacion: NumberInt(6) }));
probar('RF1: calificación 0', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, calificacion: NumberInt(0) }));
probar('RF1: calificación como texto "5"', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, calificacion: '5' }));
probar('RF1: sin calificación', 'RECHAZADO', () => { const d = base(); delete d.calificacion; d.pasajero.documento_identidad = 1020000002; ins(d); });
probar('RF1: sin comentario', 'RECHAZADO', () => { const d = base(); delete d.comentario; d.pasajero.documento_identidad = 1020000002; ins(d); });
probar('RF1: comentario vacío', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, comentario: '' }));
probar('RF1: comentario de 1001 caracteres', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, comentario: 'a'.repeat(1001) }));
probar('RF1: sin conductor', 'RECHAZADO', () => { const d = base(); delete d.conductor; d.pasajero.documento_identidad = 1020000002; ins(d); });
probar('RF1: conductor sin nombre', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, conductor: { documento_identidad: 1010000001 } }));
probar('RF1: documento del pasajero en 0', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 0, nombre: 'X' } }));
probar('RF1: id_viaje como texto', 'RECHAZADO', () => ins({ ...base(), id_viaje: 'V-1', pasajero: { documento_identidad: 1020000002, nombre: 'X' } }));
probar('RF1: fecha_creacion como texto', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, fecha_creacion: '2026-11-30' }));
probar('RF1: estado inexistente "PENDIENTE"', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, estado: 'PENDIENTE' }));
probar('RF1: campo no definido en el esquema', 'RECHAZADO', () => ins({ ...base(), pasajero: { documento_identidad: 1020000002, nombre: 'X' }, campo_extra: true }));
probar('RF1: segunda reseña del mismo pasajero al mismo viaje', 'RECHAZADO', () => ins(base()));

print('\n------------------------------ RF2: editar reseña ------------------------------');
const filtro = { id_viaje: ID_VIAJE_PRUEBA, 'pasajero.documento_identidad': 1020000001 };
probar('RF2: edición válida (calificación 4 + fecha_edicion)', 'ACEPTADO', () =>
  db.resenas.updateOne(filtro, { $set: { calificacion: NumberInt(4), comentario: 'Buen viaje, algo de tráfico.', fecha_edicion: new Date() } }));
probar('RF2: editar calificación a 7', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { calificacion: NumberInt(7) } }));
probar('RF2: editar calificación a -1', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { calificacion: NumberInt(-1) } }));
probar('RF2: calificación como texto', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { calificacion: 'cuatro' } }));
probar('RF2: borrar el comentario ($unset)', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $unset: { comentario: '' } }));
probar('RF2: comentario vacío', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { comentario: '' } }));
probar('RF2: fecha_edicion como texto', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { fecha_edicion: 'hoy' } }));
probar('RF2: votos útiles negativos', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { votos_utiles: NumberInt(-3) } }));
probar('RF2: estado ELIMINADA sin registro de eliminación', 'RECHAZADO', () => db.resenas.updateOne(filtro, { $set: { estado: 'ELIMINADA' } }));

print('\n--- Documento final de prueba (debe conservar calificación 4 y el comentario editado):');
printjson(db.resenas.findOne(filtro, { _id: 0, calificacion: 1, comentario: 1, estado: 1, fecha_edicion: 1 }));

// Limpieza: se borra el documento de prueba para no alterar las consultas RFC/RFA
db.resenas.deleteMany({ id_viaje: ID_VIAJE_PRUEBA });

print(`\nResultado: ${ok} pruebas como se esperaba, ${fallos} fallos.`);
