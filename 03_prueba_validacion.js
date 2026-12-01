{
db = db.getSiblingDB("wheels_alpes");

const res = { ok: 0, fallos: 0 };

const probar = (descripcion, esperado, accion) => {
  let resultado;
  try {
    accion();
    resultado = "ACEPTADO";
  } catch (e) {
    resultado = e.code === 121 ? "RECHAZADO (121 DocumentValidationFailure)"
              : e.code === 11000 ? "RECHAZADO (11000 llave duplicada)"
              : "RECHAZADO (" + e.code + " " + e.message + ")";
  }
  const correcto = resultado.startsWith(esperado);
  if (correcto) { res.ok++; } else { res.fallos++; }
  print(`${correcto ? "OK   " : "FALLO"} | esperado ${esperado.padEnd(9)} | ${resultado.padEnd(42)} | ${descripcion}`);
};

const DOC_CONDUCTOR = 900001, DOC_PASAJERO = 9000000002, VIAJE = 900100;
const conductor = { documento_identidad: DOC_CONDUCTOR, nombre: "Laura Gómez" };
const pasajero = { documento_identidad: DOC_PASAJERO, nombre: "Andrés Rojas" };
const ahora = new Date();

const limpiar = () => {
  db.resenas.deleteMany({ id_viaje: { $in: [VIAJE, 900101] } });
  db.calificaciones_pasajeros.deleteMany({ id_viaje: { $in: [VIAJE, 900101] } });
  db.viajes.deleteMany({ _id: { $in: [VIAJE, 900101, 900102, 900103] } });
  db.usuarios.deleteMany({ _id: { $in: [DOC_CONDUCTOR, DOC_PASAJERO, 900003] } });
};
limpiar();

probar("usuarios: conductor válido", "ACEPTADO", () => db.usuarios.insertOne({
  _id: DOC_CONDUCTOR, nombre: "Laura", apellido: "Gómez", correo_institucional: "l.gomez@uniandes.edu.co",
  universidad: "Universidad de los Andes", roles: ["CONDUCTOR", "PASAJERO"],
  reputacion_conductor: { total_resenas: 0, suma_calificaciones: 0, promedio: 0, total_respondidas: 0, total_eliminadas: 0 },
  fecha_sincronizacion: ahora
}));
probar("usuarios: pasajero válido (documento de 10 dígitos)", "ACEPTADO", () => db.usuarios.insertOne({
  _id: DOC_PASAJERO, nombre: "Andrés", apellido: "Rojas", universidad: "Universidad de los Andes", roles: ["PASAJERO"],
  reputacion_pasajero: { total_calificaciones: 0, suma_calificaciones: 0, promedio: 0, total_resenas_escritas: 0 }
}));
probar("viajes: viaje completado válido", "ACEPTADO", () => db.viajes.insertOne({
  _id: VIAJE, conductor, placa_vehiculo: "ABC123", localidad_origen: { id_localidad: 2, nombre: "Chapinero" },
  hora_salida: new Date("2026-11-20T07:00:00-05:00"), hora_llegada: new Date("2026-11-20T07:45:00-05:00"),
  estado_viaje: "COMPLETADO", pasajeros: [pasajero]
}));
probar("resenas: RF1 reseña válida", "ACEPTADO", () => db.resenas.insertOne({
  id_viaje: VIAJE, conductor, pasajero, calificacion: 5,
  comentario: "Muy puntual y manejó con cuidado.", fecha_creacion: ahora, estado: "PUBLICADA", votos_utiles: 0
}));
probar("resenas: RF2 edición válida (calificación 4 + fecha_edicion)", "ACEPTADO", () => {
  const r = db.resenas.updateOne({ id_viaje: VIAJE, "pasajero.documento_identidad": DOC_PASAJERO },
    { $set: { calificacion: 4, comentario: "Puntual; el carro estaba algo desordenado.", fecha_edicion: new Date() } });
  if (r.modifiedCount !== 1) throw { code: "no-modificado" };
});
probar("resenas: RF7 respuesta válida", "ACEPTADO", () => db.resenas.updateOne(
  { id_viaje: VIAJE, "pasajero.documento_identidad": DOC_PASAJERO },
  { $set: { respuesta: { texto: "¡Gracias! Lo tendré en cuenta.", fecha_creacion: new Date() } } }));
probar("calificaciones_pasajeros: RF6 calificación válida sin comentario", "ACEPTADO", () => db.calificaciones_pasajeros.insertOne({
  id_viaje: VIAJE, conductor, pasajero, puntuacion: 5, fecha_creacion: ahora
}));

const base = { id_viaje: 900101, conductor, pasajero, calificacion: 3, comentario: "Normal.",
               fecha_creacion: ahora, estado: "PUBLICADA", votos_utiles: 0 };
probar("RF1: calificación 6 (fuera de 1..5)", "RECHAZADO", () => db.resenas.insertOne({ ...base, calificacion: 6 }));
probar("RF1: calificación 0", "RECHAZADO", () => db.resenas.insertOne({ ...base, calificacion: 0 }));
probar("RF1: calificación como texto \"5\"", "RECHAZADO", () => db.resenas.insertOne({ ...base, calificacion: "5" }));
probar("RF1: sin comentario", "RECHAZADO", () => { const d = { ...base }; delete d.comentario; db.resenas.insertOne(d); });
probar("RF1: comentario vacío", "RECHAZADO", () => db.resenas.insertOne({ ...base, comentario: "" }));
probar("RF1: comentario de 1001 caracteres", "RECHAZADO", () => db.resenas.insertOne({ ...base, comentario: "x".repeat(1001) }));
probar("RF1: conductor sin nombre", "RECHAZADO", () => db.resenas.insertOne({ ...base, conductor: { documento_identidad: DOC_CONDUCTOR } }));
probar("RF1: documento del pasajero en 0", "RECHAZADO", () => db.resenas.insertOne({ ...base, pasajero: { documento_identidad: 0, nombre: "X" } }));
probar("RF1: fecha como texto", "RECHAZADO", () => db.resenas.insertOne({ ...base, fecha_creacion: "2026-11-20" }));
probar("RF1: estado inexistente", "RECHAZADO", () => db.resenas.insertOne({ ...base, estado: "BORRADOR" }));
probar("RF1: campo no definido en el esquema", "RECHAZADO", () => db.resenas.insertOne({ ...base, likes: 3 }));
probar("RF1: segunda reseña del mismo pasajero al mismo viaje", "RECHAZADO", () => db.resenas.insertOne({ ...base, id_viaje: VIAJE }));
probar("Estado ELIMINADA sin registro de eliminación", "RECHAZADO", () => db.resenas.insertOne({ ...base, estado: "ELIMINADA" }));
probar("Estado PUBLICADA con registro de eliminación", "RECHAZADO", () => db.resenas.insertOne({ ...base, eliminacion: { por: "PASAJERO", fecha: ahora } }));

const filtro = { id_viaje: VIAJE, "pasajero.documento_identidad": DOC_PASAJERO };
probar("RF2: editar calificación a 7", "RECHAZADO", () => db.resenas.updateOne(filtro, { $set: { calificacion: 7 } }));
probar("RF2: borrar el comentario", "RECHAZADO", () => db.resenas.updateOne(filtro, { $unset: { comentario: "" } }));
probar("RF2: votos útiles negativos", "RECHAZADO", () => db.resenas.updateOne(filtro, { $set: { votos_utiles: -1 } }));

probar("RF6: puntuación 0", "RECHAZADO", () => db.calificaciones_pasajeros.insertOne({
  id_viaje: 900101, conductor, pasajero, puntuacion: 0, fecha_creacion: ahora }));
probar("RF6: segunda calificación al mismo pasajero en el viaje", "RECHAZADO", () => db.calificaciones_pasajeros.insertOne({
  id_viaje: VIAJE, conductor, pasajero, puntuacion: 4, fecha_creacion: ahora }));
probar("usuarios: rol inexistente", "RECHAZADO", () => db.usuarios.insertOne({
  _id: 900003, nombre: "X", apellido: "Y", universidad: "U", roles: ["ADMIN"] }));
probar("viajes: sin pasajeros", "RECHAZADO", () => db.viajes.insertOne({
  _id: 900101, conductor, placa_vehiculo: "ABC123", localidad_origen: { id_localidad: 2, nombre: "Chapinero" },
  hora_salida: ahora, hora_llegada: ahora, estado_viaje: "COMPLETADO", pasajeros: [] }));
probar("viajes: placa con formato inválido", "RECHAZADO", () => db.viajes.insertOne({
  _id: 900102, conductor, placa_vehiculo: "abc-123", localidad_origen: { id_localidad: 2, nombre: "Chapinero" },
  hora_salida: ahora, hora_llegada: ahora, estado_viaje: "COMPLETADO", pasajeros: [pasajero] }));
probar("viajes: estado PROGRAMADO (solo se replican completados)", "RECHAZADO", () => db.viajes.insertOne({
  _id: 900103, conductor, placa_vehiculo: "ABC123", localidad_origen: { id_localidad: 2, nombre: "Chapinero" },
  hora_salida: ahora, hora_llegada: ahora, estado_viaje: "PROGRAMADO", pasajeros: [pasajero] }));

probar("RF8: conductor elimina la reseña (estado + eliminacion en la misma operación)", "ACEPTADO", () => db.resenas.updateOne(filtro,
  { $set: { estado: "ELIMINADA", eliminacion: { por: "CONDUCTOR", fecha: new Date(), motivo: "Lenguaje ofensivo" } } }));

limpiar();

print(`\nResultado: ${res.ok} pruebas como se esperaba, ${res.fallos} fallos.`);
}
