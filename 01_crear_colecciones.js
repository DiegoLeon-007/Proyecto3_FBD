{
const DB_NAME = "wheels_alpes";
db = db.getSiblingDB(DB_NAME);

const COLECCIONES = ["usuarios", "viajes", "resenas", "calificaciones_pasajeros"];

const existentes = db.getCollectionNames();
COLECCIONES.forEach((nombre) => {
  if (existentes.includes(nombre)) {
    print(`- ${nombre}: ya existe, se conserva`);
  } else {
    db.createCollection(nombre);
    print(`+ ${nombre}: creada`);
  }
});

db.usuarios.createIndex({ universidad: 1 }, { name: "ix_usuarios_universidad" });

db.viajes.createIndex(
  { "conductor.documento_identidad": 1, hora_llegada: -1 },
  { name: "ix_viajes_conductor_fecha" }
);
db.viajes.createIndex(
  { "pasajeros.documento_identidad": 1, hora_llegada: -1 },
  { name: "ix_viajes_pasajero_fecha" }
);
db.viajes.createIndex(
  { "localidad_origen.id_localidad": 1, hora_llegada: -1 },
  { name: "ix_viajes_localidad_fecha" }
);

db.resenas.createIndex(
  { id_viaje: 1, "pasajero.documento_identidad": 1 },
  { name: "ux_resenas_viaje_pasajero", unique: true }
);
db.resenas.createIndex(
  { "conductor.documento_identidad": 1, estado: 1, fecha_creacion: -1 },
  { name: "ix_resenas_conductor_estado_fecha" }
);
db.resenas.createIndex(
  { "conductor.documento_identidad": 1, estado: 1, votos_utiles: -1, fecha_creacion: -1 },
  { name: "ix_resenas_conductor_estado_utilidad" }
);
db.resenas.createIndex(
  { "pasajero.documento_identidad": 1, fecha_creacion: -1 },
  { name: "ix_resenas_pasajero_fecha" }
);
db.resenas.createIndex(
  { fecha_creacion: 1 },
  { name: "ix_resenas_fecha" }
);

db.calificaciones_pasajeros.createIndex(
  { id_viaje: 1, "pasajero.documento_identidad": 1 },
  { name: "ux_calif_viaje_pasajero", unique: true }
);
db.calificaciones_pasajeros.createIndex(
  { "pasajero.documento_identidad": 1, fecha_creacion: -1 },
  { name: "ix_calif_pasajero_fecha" }
);
db.calificaciones_pasajeros.createIndex(
  { "conductor.documento_identidad": 1, fecha_creacion: -1 },
  { name: "ix_calif_conductor_fecha" }
);

print("\nColecciones e índices de " + DB_NAME + ":");
COLECCIONES.forEach((nombre) => {
  const indices = db.getCollection(nombre).getIndexes().map((i) => i.name);
  print(`  ${nombre}: ${indices.join(", ")}`);
});
}
