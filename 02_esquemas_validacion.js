{
const DB_NAME = "wheels_alpes";
db = db.getSiblingDB(DB_NAME);

const DOCUMENTO = {
  bsonType: ["int", "long", "double"], minimum: 1, maximum: 999999999999,
  description: "USUARIO.documento_identidad en Oracle"
};
const ID_ORACLE = { bsonType: ["int", "long"], minimum: 1, description: "ID IDENTITY de Oracle (id_viaje, id_localidad)" };
const ESTRELLAS = { bsonType: "int", minimum: 1, maximum: 5, description: "Calificación de 1 a 5 estrellas" };
const CONTADOR = { bsonType: "int", minimum: 0 };
const PROMEDIO = { bsonType: ["double", "int", "decimal"], minimum: 0, maximum: 5 };

const REF_USUARIO = {
  bsonType: "object",
  required: ["documento_identidad", "nombre"],
  additionalProperties: false,
  properties: {
    documento_identidad: DOCUMENTO,
    nombre: { bsonType: "string", minLength: 1, maxLength: 101, description: "nombre + ' ' + apellido" }
  }
};

const REF_LOCALIDAD = {
  bsonType: "object",
  required: ["id_localidad", "nombre"],
  additionalProperties: false,
  properties: {
    id_localidad: ID_ORACLE,
    nombre: { bsonType: "string", minLength: 1, maxLength: 20 }
  }
};

const esquemaUsuarios = {
  $jsonSchema: {
    bsonType: "object",
    title: "Usuario (réplica de USUARIO en Oracle) con resumen de reputación",
    required: ["_id", "nombre", "apellido", "universidad", "roles"],
    additionalProperties: false,
    properties: {
      _id: DOCUMENTO,
      nombre: { bsonType: "string", minLength: 1, maxLength: 50 },
      apellido: { bsonType: "string", minLength: 1, maxLength: 50 },
      correo_institucional: {
        bsonType: "string", maxLength: 50,
        pattern: "^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$"
      },
      universidad: { bsonType: "string", minLength: 1, maxLength: 50 },

      roles: {
        bsonType: "array", minItems: 1, maxItems: 2, uniqueItems: true,
        items: { enum: ["CONDUCTOR", "PASAJERO"] }
      },

      reputacion_conductor: {
        bsonType: "object",
        required: ["total_resenas", "suma_calificaciones", "promedio", "total_respondidas", "total_eliminadas"],
        additionalProperties: false,
        properties: {
          total_resenas: CONTADOR,
          suma_calificaciones: CONTADOR,
          promedio: PROMEDIO,
          total_respondidas: CONTADOR,
          total_eliminadas: CONTADOR
        }
      },

      reputacion_pasajero: {
        bsonType: "object",
        required: ["total_calificaciones", "suma_calificaciones", "promedio", "total_resenas_escritas"],
        additionalProperties: false,
        properties: {
          total_calificaciones: CONTADOR,
          suma_calificaciones: CONTADOR,
          promedio: PROMEDIO,
          total_resenas_escritas: CONTADOR
        }
      },
      fecha_sincronizacion: { bsonType: "date" }
    }
  }
};

const esquemaViajes = {
  $jsonSchema: {
    bsonType: "object",
    title: "Viaje completado (réplica ligera de VIAJE en Oracle)",
    required: ["_id", "conductor", "placa_vehiculo", "localidad_origen", "hora_salida", "hora_llegada", "estado_viaje", "pasajeros"],
    additionalProperties: false,
    properties: {
      _id: ID_ORACLE,
      conductor: REF_USUARIO,
      placa_vehiculo: { bsonType: "string", pattern: "^[A-Z0-9]{5,6}$" },
      localidad_origen: REF_LOCALIDAD,
      hora_salida: { bsonType: "date" },
      hora_llegada: { bsonType: "date" },
      estado_viaje: { enum: ["COMPLETADO"], description: "Solo se replican viajes completados" },
      pasajeros: {
        bsonType: "array", minItems: 1, maxItems: 8,
        description: "Acotado por VEHICULO.capacidad (1 a 8)",
        items: REF_USUARIO
      }
    }
  }
};

const esquemaResenas = {
  $jsonSchema: {
    bsonType: "object",
    title: "Reseña de un pasajero a un conductor",
    required: ["_id", "id_viaje", "conductor", "pasajero", "calificacion", "comentario", "fecha_creacion", "estado", "votos_utiles"],
    additionalProperties: false,
    properties: {
      _id: { bsonType: "objectId" },
      id_viaje: ID_ORACLE,
      conductor: REF_USUARIO,
      pasajero: REF_USUARIO,
      calificacion: ESTRELLAS,
      comentario: { bsonType: "string", minLength: 1, maxLength: 1000 },
      fecha_creacion: { bsonType: "date" },
      fecha_edicion: { bsonType: "date", description: "Última edición del pasajero (RF2)" },
      estado: { enum: ["PUBLICADA", "DESTACADA", "ELIMINADA"] },
      votos_utiles: CONTADOR,

      respuesta: {
        bsonType: "object",
        required: ["texto", "fecha_creacion"],
        additionalProperties: false,
        properties: {
          texto: { bsonType: "string", minLength: 1, maxLength: 1000 },
          fecha_creacion: { bsonType: "date" },
          fecha_edicion: { bsonType: "date" }
        }
      },

      eliminacion: {
        bsonType: "object",
        required: ["por", "fecha"],
        additionalProperties: false,
        properties: {
          por: { enum: ["PASAJERO", "CONDUCTOR"] },
          fecha: { bsonType: "date" },
          motivo: { bsonType: "string", maxLength: 500 }
        }
      }
    },

    anyOf: [
      { properties: { estado: { enum: ["ELIMINADA"] } }, required: ["eliminacion"] },
      { properties: { estado: { enum: ["PUBLICADA", "DESTACADA"] } }, not: { required: ["eliminacion"] } }
    ]
  }
};

const esquemaCalificaciones = {
  $jsonSchema: {
    bsonType: "object",
    title: "Calificación de un conductor a un pasajero",
    required: ["_id", "id_viaje", "conductor", "pasajero", "puntuacion", "fecha_creacion"],
    additionalProperties: false,
    properties: {
      _id: { bsonType: "objectId" },
      id_viaje: ID_ORACLE,
      conductor: REF_USUARIO,
      pasajero: REF_USUARIO,
      puntuacion: ESTRELLAS,
      comentario: { bsonType: "string", minLength: 1, maxLength: 280, description: "Comentario breve opcional" },
      fecha_creacion: { bsonType: "date" }
    }
  }
};

const ESQUEMAS = {
  usuarios: esquemaUsuarios,
  viajes: esquemaViajes,
  resenas: esquemaResenas,
  calificaciones_pasajeros: esquemaCalificaciones
};

Object.entries(ESQUEMAS).forEach(([coleccion, validator]) => {
  const r = db.runCommand({
    collMod: coleccion,
    validator: validator,
    validationLevel: "strict",
    validationAction: "error"
  });
  print(`${coleccion}: ${r.ok === 1 ? "esquema aplicado" : "ERROR " + JSON.stringify(r)}`);
});
}
