db.miembros.insertMany([
  {
    "_id": "52520712V",
    "datos_personales": {
      "nombre": "Manu",
      "apellidos": "Abella Pons",
      "fecha_nacimiento": ISODate("1998-05-18T00:00:00Z"),
      "telefono": "678227590",
      "direccion": "Cuesta de Curro Manrique Apt."
    },
    "fecha_alta": ISODate("2024-08-13T00:00:00Z"),
    "pagos": [
       { "fecha": ISODate("2024-08-29T00:00:00Z"), 
        "monto": 34.99, 
        "concepto": "Mensualidad de gimnasio", 
        "metodo_pago": "Efectivo" },
      { "fecha": ISODate("2024-09-29T00:00:00Z"), 
        "monto": 34.99, 
        "concepto": "Mensualidad de gimnasio", 
        "metodo_pago": "Transferencia" },
      { "fecha": ISODate("2024-10-29T00:00:00Z"), 
         "monto": 34.99,
        "concepto": "Mensualidad de gimnasio", 
        "metodo_pago": "Tarjeta" }
    ],
    "membresias": [
      {
        "fecha_alta": ISODate("2024-08-13T00:00:00Z"),
        "modalidad": "Premium",
        "periodicidad": "Mensual",
      }
    ],
    "rutinas_asignadas": [
      {
        "nivel": "Principiante",
        "tipo": "Entrenamiento de movilidad articular",
        "dni_entrenador": "97193067D",
        "fecha_comienzo": ISODate("2024-11-20T00:00:00Z"),
        "estado": "En progreso",
        "duracion_semana": 4
      }
    ],
    "asistencias_a_clases": [
      {
        "nombre_clase": "Yoga",
        "hora_inicio": "08:00:00",
        "dia_semana": "Lunes",
        "fecha": ISODate("2024-08-18T00:00:00Z"),
        "calificacion": 5,
        "comentario": "Excelente para descansar, muy relajante"
      }
    ]
  },
  {
    "_id": "66622721C",
    "datos_personales": {
      "nombre": "Fátima",
      "apellidos": "Pozo Mármol",
      "fecha_nacimiento": ISODate("1973-02-25T00:00:00Z"),
      "telefono": "668164749",
      "direccion": "Avda. Pilar Cerezo Puerta"
    },
    "fecha_alta": ISODate("2024-08-10T00:00:00Z"),
    "pagos": [
      {
        "fecha": ISODate("2024-08-15T00:00:00Z"),
        "monto": 54.99,
        "concepto": "Mensualidad de gimnasio",
        "metodo_pago": "Efectivo"
      }
    ],
    "membresias": [
      {
        "fecha_alta": ISODate("2024-08-10T00:00:00Z"),
        "modalidad": "Estudiante",
        "periodicidad": "Trimestral",
      }
    ],
    "rutinas_asignadas": [
      {
        "nivel": "Intermedio",
        "tipo": "Circuito de fuerza en máquinas",
        "dni_entrenador": "45392882W",
        "fecha_comienzo": ISODate("2024-09-10T00:00:00Z"),
        "estado": "En progreso",
        "duracion_semana": 6
      }
    ],
    "asistencias_a_clases": [
      {
        "nombre_clase": "Pilates",
        "hora_inicio": "09:30:00",
        "dia_semana": "Martes",
        "fecha": ISODate("2024-08-12T00:00:00Z"),
        "calificacion": 4,
        "comentario": "Muy bien, pero algo exigente"
      },
      {
        "nombre_clase": "Zumba",
        "hora_inicio": "18:30:00",
        "dia_semana": "Viernes",
        "fecha": ISODate("2024-08-16T00:00:00Z"),
        "calificacion": 5,
        "comentario": "¡Súper divertida!"
      }
    ]
  },
  {
    "_id": "57133882N",
    "datos_personales": {
      "nombre": "Amada",
      "apellidos": "Ferrando Calvet",
      "fecha_nacimiento": ISODate("1968-12-27T00:00:00Z"),
      "telefono": "650200943",
      "direccion": "Via Geraldo Sebastián Piso"
    },
    "fecha_alta": ISODate("2024-07-08T00:00:00Z"),
    "pagos": [
      {
        "fecha": ISODate("2024-07-10T00:00:00Z"),
        "monto": 299.99,
        "concepto": "Mensualidad de gimnasio",
        "metodo_pago": "Tarjeta"
      }
    ],
    "membresias": [
      {
        "fecha_alta": ISODate("2024-07-08T00:00:00Z"),
        "modalidad": "Premium",
        "periodicidad": "Anual",
      }
    ],
    "rutinas_asignadas": [
      {
        "nivel": "Avanzado",
        "tipo": "Entrenamiento de resistencia con pesas",
        "dni_entrenador": "74596331L",
        "fecha_comienzo": ISODate("2024-08-01T00:00:00Z"),
        "estado": "Completada",
        "duracion_semana": 8
      }
    ],
    "asistencias_a_clases": [
      {
        "nombre_clase": "Boxeo",
        "hora_inicio": "11:00:00",
        "dia_semana": "Miércoles",
        "fecha": ISODate("2024-07-12T00:00:00Z"),
        "calificacion": 4,
        "comentario": "Muy intensa pero me hizo sentir fuerte"
      }
    ]
  },
  {
    "_id": "49408919V",
    "datos_personales": {
      "nombre": "Roldán",
      "apellidos": "Adán Vidal",
      "fecha_nacimiento": ISODate("1992-08-08T00:00:00Z"),
      "telefono": "618354242",
      "direccion": "Paseo Judith Solsona"
    },
    
    "fecha_alta": ISODate("2024-07-04T00:00:00Z"),
    "pagos": [
      { "fecha": ISODate("2024-07-29T00:00:00Z"), 
        "monto": 24.99, 
        "concepto": "Mensualidad de gimnasio", 
        "metodo_pago": "Efectivo" },
      { "fecha": ISODate("2024-08-29T00:00:00Z"), 
        "monto": 24.99, 
        "concepto": "Mensualidad de gimnasio", 
        "metodo_pago": "Transferencia" },
      { "fecha": ISODate("2024-09-29T00:00:00Z"), 
         "monto": 24.99,
        "concepto": "Mensualidad de gimnasio", 
        "metodo_pago": "Tarjeta" }
    ],
    "membresias": [
      { "fecha_alta": ISODate("2024-07-04T00:00:00Z"), 
      "modalidad": "Basica", 
      "periodicidad": "Mensual" },
      { "fecha_alta": ISODate("2024-11-13T00:00:00Z"),
      "modalidad": "Premium", 
      "periodicidad": "Mensual"}
    ],
    "rutinas_asignadas": [
      { "nivel": "Principiante",
      "tipo": "Entrenamiento de movilidad articular", 
      "dni_entrenador": "97193067D", 
      "fecha_comienzo": ISODate("2024-11-20T00:00:00Z"), 
      "estado": "En progreso", 
      "duracion_semana": 4 },
      { "nivel": "Intermedio", 
      "tipo": "Circuito de fuerza en máquinas",
      "dni_entrenador": "81784246Q", 
      "fecha_comienzo": ISODate("2024-12-05T00:00:00Z"), 
      "estado": "En progreso", 
      "duracion_semana": 5 }
    ],
    "asistencias_a_clases": [
      { "nombre_clase": "Yoga", "hora_inicio": "08:00:00", "dia_semana": "Lunes", "fecha": ISODate("2024-08-15T00:00:00Z"), "calificacion": 5, "comentario": "Excelente para descansar, muy relajante" },
      { "nombre_clase": "Pilates", "hora_inicio": "09:30:00", "dia_semana": "Martes", "fecha": ISODate("2024-08-18T00:00:00Z"), "calificacion": 4, "comentario": "Muy bien, pero algo exigente" },
      { "nombre_clase": "Boxeo", "hora_inicio": "11:00:00", "dia_semana": "Miércoles", "fecha": ISODate("2024-08-21T00:00:00Z"), "calificacion": 3, "comentario": "Clases intensas, me cuesta seguir el ritmo" },
      { "nombre_clase": "Spinning", "hora_inicio": "14:00:00", "dia_semana": "Viernes", "fecha": ISODate("2024-08-23T00:00:00Z"), "calificacion": 4, "comentario": "¡Súper energizante! Me sentí genial" }
    ]
  },
  {
    "_id": "20666769G",
    "datos_personales": {
      "nombre": "Cristina",
      "apellidos": "Elorza Urrutia",
      "fecha_nacimiento": ISODate("1966-10-26T00:00:00Z"),
      "telefono": "663577115",
      "direccion": "Vial Manolo Prada Puerta"
    },
    "fecha_alta": ISODate("2024-08-11T00:00:00Z"),
    "pagos": [
      { "fecha": ISODate("2024-07-14T00:00:00Z"), "monto": 19.99, "concepto": "Mensualidad de gimnasio", "metodo_pago": "Efectivo" },
      { "fecha": ISODate("2024-08-14T00:00:00Z"), "monto": 19.99, "concepto": "Mensualidad de gimnasio", "metodo_pago": "Transferencia" },
      { "fecha": ISODate("2024-09-14T00:00:00Z"), "monto": 19.99, "concepto": "Mensualidad", "metodo_pago": "Tarjeta" }
    ],
    "membresias": [
      { "fecha_alta": ISODate("2024-08-11T00:00:00Z"), "modalidad": "Estudiante", "periodicidad": "Mensual"}
    ],
    "rutinas_asignadas": [
      { "nivel": "Intermedio", "tipo": "Carrera en cinta con intervalos", "dni_entrenador": "45392882W", "fecha_comienzo": ISODate("2024-07-15T00:00:00Z"), estado: "En progreso", "duracion_semana": 4 },
      { "nivel": "Avanzado", "tipo": "Entrenamiento de levantamiento olímpico", "dni_entrenador": "15272060H", "fecha_comienzo": ISODate("2024-12-01T00:00:00Z"), estado: "Suspendida", "duracion_semana": 6 }
    ],
    "asistencias_a_clases": [
      { "nombre_clase": "Spinning", "hora_inicio": "14:00:00", "dia_semana": "Lunes", "fecha": ISODate("2024-07-24T00:00:00Z"), "calificacion": 5, "comentario": "Genial, me encantó el ritmo" },
      { "nombre_clase": "Boxeo", "hora_inicio": "11:00:00", "dia_semana": "Miércoles", "fecha": ISODate("2024-07-23T00:00:00Z"), "calificacion": 3, "comentario": "Muy intensa para mí, pero valió la pena" },
      { "nombre_clase": "Pilates", "hora_inicio": "09:30:00", "dia_semana": "Martes", "fecha": ISODate("2024-07-29T00:00:00Z"), "calificacion": 4, "comentario": "Muy bien, pero siento que fue corta" },
      { "nombre_clase": "Zumba", "hora_inicio": "18:30:00", "dia_semana": "Viernes", "fecha": ISODate("2024-08-02T00:00:00Z"), "calificacion": 5, "comentario": "¡Súper divertida, me sentí llena de energía!" }
    ]
  },
  {
    "_id": "73821342U",
    "datos_personales": {
      "nombre": "Marco",
      "apellidos": "Arroyo Oliver",
      "fecha_nacimiento": ISODate("1989-06-11T00:00:00Z"),
      "telefono": "621413134",
      "direccion": "Alameda Ibán Jáuregui Apt."
    },
    "fecha_alta": ISODate("2024-09-28T00:00:00Z"),
    "pagos": [
      { "fecha": ISODate("2024-09-30T00:00:00Z"), "monto": 199.99, "concepto": "Mensualidad de gimnasio", "metodo_pago": "Transferencia" }
    ],
    "membresias": [
      { "fecha_alta": ISODate("2024-09-28T00:00:00Z"), "modalidad": "Estudiante", "periodicidad": "Anual"}
    ],
    "rutinas_asignadas": [
      { "nivel": "Principiante", "tipo": "Entrenamiento básico con máquinas", "dni_entrenador": "51968451Y", "fecha_comienzo": ISODate("2024-10-05T00:00:00Z"), estado: "En progreso", "duracion_semana": 6 }
    ],
    "asistencias_a_clases": [
      { "nombre_clase": "Spinning", "hora_inicio": "14:00:00", "dia_semana": "Lunes", "fecha": ISODate("2024-10-05T00:00:00Z"), "calificacion": 5, "comentario": "Energizante y motivadora" },
      { "nombre_clase": "Yoga", "hora_inicio": "08:00:00", "dia_semana": "Lunes", "fecha": ISODate("2024-10-06T00:00:00Z"), "calificacion": 5, "comentario": "Excelente para la flexibilidad" }
    ]
  },
  {
    "_id": "10620071F",
    "datos_personales": {
      "nombre": "Román",
      "apellidos": "Diez Frutos",
      "fecha_nacimiento": ISODate("1971-11-07T00:00:00Z"),
      "telefono": "670025741",
      "direccion": "Cuesta de Manuel Vergara"
    },
    "fecha_alta": ISODate("2024-11-03T00:00:00Z"),
    "pagos": [
      { "fecha": ISODate("2024-11-10T00:00:00Z"), "monto": 89.99, "concepto": "Mensualidad de gimnasio", "metodo_pago": "Efectivo" }
    ],
    "membresias": [
      { "fecha_alta": ISODate("2024-09-19T00:00:00Z"), "modalidad": "Premium", "periodicidad": "Trimestral"},
      { "fecha_alta": ISODate("2024-12-13T00:00:00Z"), "modalidad": "Premium", "periodicidad": "Mensual"}
    ],
    "rutinas_asignadas": [
      { "nivel": "Avanzado", "tipo": "Entrenamiento de levantamiento olímpico", "dni_entrenador": "39506834J", "fecha_comienzo": ISODate("2024-12-01T00:00:00Z"), estado: "En progreso", "duracion_semana": 8 }
    ],
    "asistencias_a_clases": [
      { "nombre_clase": "Yoga", "hora_inicio": "08:00:00", "dia_semana": "Lunes", "fecha": ISODate("2024-12-05T00:00:00Z"), "calificacion": 4, "comentario": "Excelente para la postura" }
    ]
  }
]);