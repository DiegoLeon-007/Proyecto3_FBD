(function () {
  const wdb = db.getSiblingDB("wheels_alpes");

  // ---------- Generador pseudoaleatorio con semilla (mulberry32) ----------
  let semilla = 20261130;
  function rnd() {
    semilla = (semilla + 0x6D2B79F5) | 0;
    let t = Math.imul(semilla ^ (semilla >>> 15), 1 | semilla);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  }
  const entero = (a, b) => a + Math.floor(rnd() * (b - a + 1));
  const elegir = (arr) => arr[Math.floor(rnd() * arr.length)];
  const ruido = () => (rnd() + rnd() + rnd() - 1.5) * 1.3;
  const estrellas = (x) => Math.max(1, Math.min(5, Math.round(x)));
  const MIN = 60 * 1000, HORA = 60 * MIN, DIA = 24 * HORA;
  const AHORA = Date.UTC(2026, 10, 29, 17, 0); // 29-nov-2026 12:00 Bogotá

  // ---------- Catálogos ----------
  const UNIVERSIDADES = [
    { nombre: "Universidad de los Andes", dominio: "uniandes.edu.co" },
    { nombre: "Pontificia Universidad Javeriana", dominio: "javeriana.edu.co" },
    { nombre: "Universidad Nacional de Colombia", dominio: "unal.edu.co" }
  ];
  const LOCALIDADES = [
    { id: 1, nombre: "Chapinero" }, { id: 2, nombre: "Usaquén" },
    { id: 3, nombre: "Suba" }, { id: 4, nombre: "Teusaquillo" },
    { id: 5, nombre: "Kennedy" }, { id: 6, nombre: "Engativá" }
  ];

  // [nombre, apellido, universidad, localidad habitual, calidad base,
  //  tendencia por mes, tasa de respuesta, placa, también es pasajero]
  const CONDUCTORES = [
    ["Laura", "Gómez", 0, 0, 4.6, 0.00, 0.85, "KJT482", false],
    ["Andrés", "Rojas", 0, 1, 2.6, 0.08, 0.40, "HZP193", false], // mejora
    ["Valentina", "Pardo", 0, 3, 4.3, 0.00, 0.20, "RTM551", true],
    ["Santiago", "Herrera", 0, 2, 3.3, 0.00, 0.60, "BCX720", false],
    ["Camila", "Ortiz", 1, 0, 4.8, 0.00, 0.95, "MNO384", false],
    ["Felipe", "Castro", 1, 4, 4.7, -0.07, 0.50, "QWE917", false], // empeora
    ["Daniela", "Moreno", 1, 1, 3.9, 0.00, 0.10, "LPA266", false],
    ["Juan", "Vargas", 1, 5, 4.1, 0.01, 0.70, "TYU845", true],
    ["Mariana", "Silva", 2, 3, 4.4, 0.00, 0.30, "ZXC109", false],
    ["Nicolás", "Ramírez", 2, 4, 3.0, 0.02, 0.90, "GHJ632", false],
    ["Paula", "Torres", 2, 5, 4.0, 0.00, 0.00, "VBN478", false],
    ["Sebastián", "Díaz", 2, 2, 4.5, 0.00, 0.65, "DFG305", false]
  ];
  const PASAJEROS = [
    ["Sofía", "Martínez"], ["Mateo", "López"], ["Isabella", "García"],
    ["Samuel", "Rodríguez"], ["Gabriela", "Hernández"], ["Tomás", "Sánchez"],
    ["Natalia", "Ramos"], ["David", "Cruz"], ["Juliana", "Mejía"],
    ["Alejandro", "Ríos"], ["Catalina", "Peña"], ["Daniel", "Suárez"],
    ["Manuela", "Cárdenas"], ["Esteban", "Rincón"], ["Antonia", "Valencia"],
    ["Martín", "Osorio"], ["Lucía", "Navarro"], ["Emilio", "Salazar"],
    ["Sara", "Guzmán"], ["Diego", "Acosta"], ["Victoria", "Medina"],
    ["Pablo", "Quintero"], ["Elena", "Bermúdez"], ["Simón", "Zapata"]
  ];

  const COMENTARIOS = {
    5: ["Excelente viaje, muy puntual y amable.", "Conduce con mucha precaución, lo recomiendo.", "Súper buena experiencia, el carro impecable."],
    4: ["Buen viaje, llegamos a tiempo.", "Muy amable, aunque la música estaba algo alta.", "Todo bien, buena conversación."],
    3: ["Viaje normal, hubo un pequeño retraso.", "Bien, pero cambió el punto de encuentro sin avisar con tiempo."],
    2: ["Llegó tarde y no avisó.", "Manejo un poco brusco en la autopista."],
    1: ["Muy mala experiencia, llegó 30 minutos tarde.", "Manejo imprudente, no me sentí seguro."]
  };
  const RESP_BUENA = ["¡Gracias por tu comentario! Fue un gusto llevarte.", "Gracias, espero volver a coincidir pronto."];
  const RESP_MALA = ["Lamento lo ocurrido, tendré en cuenta tu comentario para mejorar.", "Hubo un trancón fuerte ese día, disculpa el retraso."];
  const MOTIVOS = ["Lenguaje ofensivo", "Contenido ajeno al viaje", "Incluye datos personales de terceros"];
  const COMENT_PASAJERO = ["Muy puntual.", "Pasajero amable y respetuoso.", "Llegó tarde al punto de encuentro.", "Excelente compañía."];

  const sinTildes = (s) => s.normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase();

  // ---------- Usuarios ----------
  const usuarios = [];
  const conductores = CONDUCTORES.map((c, i) => {
    const u = {
      _id: 1010000001 + i, nombre: c[0], apellido: c[1],
      universidad: UNIVERSIDADES[c[2]].nombre,
      correo_institucional: sinTildes(c[0] + "." + c[1]) + "@" + UNIVERSIDADES[c[2]].dominio,
      roles: c[8] ? ["CONDUCTOR", "PASAJERO"] : ["CONDUCTOR"]
    };
    usuarios.push(u);
    return { u, zona: c[3], base: c[4], tendencia: c[5], tasaResp: c[6], placa: c[7] };
  });
  const pasajeros = PASAJEROS.map((p, i) => {
    const uni = UNIVERSIDADES[i % 3];
    const u = {
      _id: 1020000001 + i, nombre: p[0], apellido: p[1], universidad: uni.nombre,
      correo_institucional: sinTildes(p[0] + "." + p[1]) + "@" + uni.dominio,
      roles: ["PASAJERO"]
    };
    usuarios.push(u);
    return { u, base: 3.6 + rnd() * 1.4 };
  });
  // Conductores que también viajan como pasajeros
  conductores.filter(c => c.u.roles.includes("PASAJERO"))
    .forEach(c => pasajeros.push({ u: c.u, base: 4.5 }));

  const ref = (u) => ({ documento_identidad: u._id, nombre: u.nombre + " " + u.apellido });

  // ---------- Viajes ----------
  const INICIO_DIA = Date.UTC(2025, 0, 1); // 1-ene-2025
  const DIAS = 693;                         // hasta ~24-nov-2026
  const N_VIAJES = 900;
  const crudos = [];
  for (let i = 0; i < N_VIAJES; i++) {
    const c = elegir(conductores);
    const salida = INICIO_DIA + entero(0, DIAS - 1) * DIA + (entero(6, 20) + 5) * HORA + entero(0, 59) * MIN;
    crudos.push({ c, salida });
  }
  crudos.sort((a, b) => a.salida - b.salida);

  const viajes = [], resenas = [], calificaciones = [];
  crudos.forEach((v, idx) => {
    const id = idx + 1;
    const loc = rnd() < 0.75 ? LOCALIDADES[v.c.zona] : elegir(LOCALIDADES);
    const llegada = v.salida + entero(20, 60) * MIN;
    const k = entero(1, 4);
    const candidatos = pasajeros.filter(p => p.u._id !== v.c.u._id);
    const elegidos = [];
    while (elegidos.length < k) {
      const p = elegir(candidatos);
      if (!elegidos.includes(p)) elegidos.push(p);
    }
    viajes.push({
      _id: NumberInt(id),
      conductor: ref(v.c.u),
      placa_vehiculo: v.c.placa,
      localidad_origen: { id_localidad: NumberInt(loc.id), nombre: loc.nombre },
      hora_salida: new Date(v.salida),
      hora_llegada: new Date(llegada),
      estado_viaje: "COMPLETADO",
      pasajeros: elegidos.map(p => ref(p.u))
    });

    const mes = (new Date(v.salida).getUTCFullYear() - 2025) * 12 + new Date(v.salida).getUTCMonth();

    elegidos.forEach(p => {
      // Reseña pasajero -> conductor (≈70 % de los casos)
      if (rnd() < 0.70) {
        const cal = estrellas(v.c.base + v.c.tendencia * mes + ruido());
        const fecha = llegada + entero(10, 2880) * MIN;
        const r = {
          id_viaje: NumberInt(id),
          conductor: ref(v.c.u),
          pasajero: ref(p.u),
          calificacion: NumberInt(cal),
          comentario: elegir(COMENTARIOS[cal]),
          fecha_creacion: new Date(fecha),
          estado: "PUBLICADA",
          votos_utiles: NumberInt(entero(0, 12))
        };
        if (rnd() < 0.10) r.fecha_edicion = new Date(fecha + entero(1, 48) * HORA);
        if (rnd() < v.c.tasaResp) {
          r.respuesta = {
            texto: elegir(cal >= 4 ? RESP_BUENA : RESP_MALA),
            fecha_creacion: new Date(Math.min(fecha + entero(1, 72) * HORA, AHORA))
          };
        }
        const e = rnd();
        if (e < 0.06) {
          r.estado = "ELIMINADA";
          const porConductor = rnd() < 0.6;
          r.eliminacion = {
            por: porConductor ? "CONDUCTOR" : "PASAJERO",
            fecha: new Date(Math.min(fecha + entero(1, 10) * DIA, AHORA))
          };
          if (porConductor) r.eliminacion.motivo = elegir(MOTIVOS);
        } else if (cal === 5 && rnd() < 0.25) {
          r.estado = "DESTACADA";
        }
        resenas.push(r);
      }
      // Calificación conductor -> pasajero (≈80 % de los casos)
      if (rnd() < 0.80) {
        const cp = {
          id_viaje: NumberInt(id),
          conductor: ref(v.c.u),
          pasajero: ref(p.u),
          puntuacion: NumberInt(estrellas(p.base + ruido())),
          fecha_creacion: new Date(llegada + entero(5, 600) * MIN)
        };
        if (rnd() < 0.5) cp.comentario = elegir(COMENT_PASAJERO);
        calificaciones.push(cp);
      }
    });
  });

  // ---------- Resumen de reputación en usuarios (patrón computado) ----------
  usuarios.forEach(u => {
    if (u.roles.includes("CONDUCTOR")) {
      const rs = resenas.filter(r => r.conductor.documento_identidad === u._id);
      const vig = rs.filter(r => r.estado !== "ELIMINADA");
      const suma = vig.reduce((s, r) => s + Number(r.calificacion), 0);
      u.reputacion_conductor = {
        total_resenas: NumberInt(vig.length),
        suma_calificaciones: NumberInt(suma),
        promedio: vig.length ? Math.round((suma / vig.length) * 100) / 100 : 0,
        total_respondidas: NumberInt(vig.filter(r => r.respuesta).length),
        total_eliminadas: NumberInt(rs.length - vig.length)
      };
    }
    if (u.roles.includes("PASAJERO")) {
      const cs = calificaciones.filter(c => c.pasajero.documento_identidad === u._id);
      const suma = cs.reduce((s, c) => s + Number(c.puntuacion), 0);
      u.reputacion_pasajero = {
        total_calificaciones: NumberInt(cs.length),
        suma_calificaciones: NumberInt(suma),
        promedio: cs.length ? Math.round((suma / cs.length) * 100) / 100 : 0,
        total_resenas_escritas: NumberInt(resenas.filter(r => r.pasajero.documento_identidad === u._id).length)
      };
    }
    u.fecha_sincronizacion = new Date(AHORA);
  });

  // ---------- Inserción ----------
  ["calificaciones_pasajeros", "resenas", "viajes", "usuarios"].forEach(c => wdb[c].deleteMany({}));
  wdb.usuarios.insertMany(usuarios);
  wdb.viajes.insertMany(viajes);
  wdb.resenas.insertMany(resenas);
  wdb.calificaciones_pasajeros.insertMany(calificaciones);

  print("usuarios:                 " + wdb.usuarios.countDocuments());
  print("viajes:                   " + wdb.viajes.countDocuments());
  print("resenas:                  " + wdb.resenas.countDocuments());
  print("calificaciones_pasajeros: " + wdb.calificaciones_pasajeros.countDocuments());
})();
