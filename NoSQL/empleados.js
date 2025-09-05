//Recepcionistas
db.empleado.insertMany([
  {
    "_id": "18344117B",
    "datos_personales": {
      "nombre": "Noelia",
      "turno": "Mañana",
      "salario": 1295.00
    },
    "puesto": "Recepcionista",
    "responsabilidades": {
      "atenciones": [
        {
          "dni_miembro": "10620071F",
          "motivo": "Problema técnico",
          "descripcion": "La máquina de cardio no está funcionando correctamente.",
          "fecha_hora": ISODate("2024-12-15T14:30:27Z")
        },
        {
          "dni_miembro": "11679526T",
          "motivo": "Consulta de servicio",
          "descripcion": "Pregunta sobre los horarios de clases de yoga.",
          "fecha_hora": ISODate("2024-10-25T09:45:12Z")
        },
        {
          "dni_miembro": "11894841Z",
          "motivo": "Solicitud de información",
          "descripcion": "Solicita información sobre los tipos de membresías disponibles.",
          "fecha_hora": ISODate("2024-11-12T11:00:53Z")
        }
      ]
    }
  },
  {
    "_id": "73715321W",
    "datos_personales": {
      "nombre": "Obdulia",
      "turno": "Tarde",
      "salario": 1466.00
    },
    "puesto": "Recepcionista",
    "responsabilidades": {
      "atenciones": [
        {
          "dni_miembro": "30988222J",
          "motivo": "Consulta de servicio",
          "descripcion": "Consulta sobre el proceso para cancelar la suscripción.",
          "fecha_hora": ISODate("2024-08-10T17:15:03Z")
        },
        {
          "dni_miembro": "51883212N",
          "motivo": "Problema técnico",
          "descripcion": "Fallo al iniciar sesión en la app del gimnasio.",
          "fecha_hora": ISODate("2024-09-03T18:20:48Z")
        },
        {
          "dni_miembro": "29387456P",
          "motivo": "Asesoramiento",
          "descripcion": "Busca mejorar su rutina cardiovascular.",
          "fecha_hora": ISODate("2024-07-29T16:40:22Z")
        }
      ]
    }
  },
  {
    "_id": "75854008T",
    "datos_personales": {
      "nombre": "Timoteo",
      "turno": "Mañana",
      "salario": 1371.00
    },
    "puesto": "Recepcionista",
    "responsabilidades": {
      "atenciones": [
        {
          "dni_miembro": "41230987L",
          "motivo": "Reparación",
          "descripcion": "El reloj digital del área de pesas está roto.",
          "fecha_hora": ISODate("2024-08-22T10:05:15Z")
        },
        {
          "dni_miembro": "61234333S",
          "motivo": "Consulta de servicio",
          "descripcion": "Consulta sobre la política de invitados.",
          "fecha_hora": ISODate("2024-11-18T08:55:39Z")
        }
      ]
    }
  },
  {
    "_id": "61881711O",
    "datos_personales": {
      "nombre": "Chus",
      "turno": "Tarde",
      "salario": 1370.00
    },
    "puesto": "Recepcionista",
    "responsabilidades": {
      "atenciones": [
        {
          "dni_miembro": "76542388T",
          "motivo": "Solicitud de información",
          "descripcion": "Pide información sobre clases especiales para mayores.",
          "fecha_hora": ISODate("2024-09-27T19:10:33Z")
        },
        {
          "dni_miembro": "83421222F",
          "motivo": "Asesoramiento",
          "descripcion": "Solicita consejos para comenzar entrenamiento funcional.",
          "fecha_hora": ISODate("2024-10-19T17:00:12Z")
        },
        {
          "dni_miembro": "94566789M",
          "motivo": "Reparación",
          "descripcion": "El sistema de ventilación del vestuario femenino no funciona.",
          "fecha_hora": ISODate("2024-11-05T20:45:00Z")
        }
      ]
    }
  }
]);

//Mantenimiento
db.empleado.insertMany([
  {
    "_id": "34782057Z",
    "datos_personales": {
      "nombre": "Juan José",
      "turno": "Mañana",
      "salario": 1272.00
    },
    "puesto": "Mantenimiento",
    "responsabilidades": {
      "salas_asignadas": [
        "Vestuario Masculino",
        "Sala speed",
        "musculacion"
      ],
      "reparaciones_realizadas": [
        {
          "descripcion": "Reparación del sistema hidráulico de abductores",
          "fecha": ISODate("2024-12-01T00:00:00Z"),
          "sala": "musculacion"
        },
        {
          "descripcion": "Revisión de discos y ajuste de resistencia",
          "fecha": ISODate("2024-10-01T00:00:00Z"),
          "sala": "musculacion"
        }
      ]
    }
  },
  {
    "_id": "42194635I",
    "datos_personales": {
      "nombre": "Arsenio",
      "turno": "Tarde",
      "salario": 1498.00
    },
    "puesto": "Mantenimiento",
    "responsabilidades": {
      "salas_asignadas": ["Sala agility"],
      "reparaciones_realizadas": [
        {
          "descripcion": "Mantenimiento preventivo y ajuste de peso",
          "fecha": ISODate("2024-12-18T00:00:00Z"),
          "sala": "musculacion"
        }
      ]
    }
  },
  {
    "_id": "22251966T",
    "datos_personales": {
      "nombre": "Bienvenida",
      "turno": "Mañana",
      "salario": 1304.00
    },
    "puesto": "Mantenimiento",
    "responsabilidades": {
      "salas_asignadas": [
        "Vestuario Femenino",
        "Pesos libres"
      ],
      "reparaciones_realizadas": [
        {
          "descripcion": "Reemplazo de cables y ajuste de polea",
          "fecha": ISODate("2024-12-18T00:00:00Z"),
          "sala": "musculacion"
        }
      ]
    }
  }
]);

//Entrenadores 
db.empleado.insertMany([
  {
    "_id": "97193067D",
    "datos_personales": { "nombre": "Inés", "turno": "Mañana", "salario": 1588.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador personal" }
  },
  {
    "_id": "81784246Q",
    "datos_personales": { "nombre": "Alma", "turno": "Tarde", "salario": 1636.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Instructor de pilates" }
  },
  {
    "_id": "74204780W",
    "datos_personales": { "nombre": "Albano", "turno": "Mañana", "salario": 1610.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador de fuerza" }
  },
  {
    "_id": "15272060H",
    "datos_personales": { "nombre": "Rosario", "turno": "Mañana", "salario": 1572.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Nutricionista deportiva",
      "clases_dirigidas": [
        { "nombre_clase": "Yoga", "hora_inicio": "08:00:00", "dia_semana": "Lunes" }
      ]
    }
  },
  {
    "_id": "48984895Z",
    "datos_personales": { "nombre": "Maricruz", "turno": "TARDE", "salario": 1628.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Entrenador personal",
      "clases_dirigidas": [
        { "nombre_clase": "Boxeo", "hora_inicio": "11:00:00", "dia_semana": "Miércoles" },
        { "nombre_clase": "Spinning", "hora_inicio": "14:00:00", "dia_semana": "Lunes" }
      ]
    }
  },
  {
    "_id": "21012337X",
    "datos_personales": { "nombre": "Sebastián", "turno": "Mañana", "salario": 1654.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Instructor de pilates" }
  },
  {
    "_id": "81772723Z",
    "datos_personales": { "nombre": "Maricruz", "turno": "Mañana", "salario": 1711.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador de fuerza" }
  },
  {
    "_id": "52743934D",
    "datos_personales": { "nombre": "Marisol", "turno": "Tarde", "salario": 1666.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Nutricionista deportiva" }
  },
  {
    "_id": "39506834J",
    "datos_personales": { "nombre": "Jacinto", "turno": "Tarde", "salario": 1666.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Entrenador personal",
      "clases_dirigidas": [
        { "nombre_clase": "Pilates", "hora_inicio": "09:30:00", "dia_semana": "Martes" }
      ]
    }
  },
  {
    "_id": "74596331L",
    "datos_personales": { "nombre": "Eutimio", "turno": "Mañana", "salario": 1543.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador de fuerza" }
  },
  {
    "_id": "45392882W",
    "datos_personales": { "nombre": "Judith", "turno": "Mañana", "salario": 1562.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Instructor de pilates" }
  },
  {
    "_id": "34972023A",
    "datos_personales": { "nombre": "Ani", "turno": "Tarde", "salario": 1716.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Nutricionista deportiva",
      "clases_dirigidas": [
        { "nombre_clase": "Zumba", "hora_inicio": "18:30:00", "dia_semana": "Viernes" }
      ]
    }
  },
  {
    "_id": "71456547O",
    "datos_personales": { "nombre": "Abril", "turno": "Tarde", "salario": 1513.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador personal" }
  },
  {
    "_id": "41874728P",
    "datos_personales": { "nombre": "Toribio", "turno": "Mañana", "salario": 1721.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Psicólogo deportivo",
      "clases_dirigidas": [
        { "nombre_clase": "Spinning", "hora_inicio": "17:00:00", "dia_semana": "Jueves" }
      ]
    }
  },
  {
    "_id": "51968451Y",
    "datos_personales": { "nombre": "Lucio", "turno": "Tarde", "salario": 1789.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador de fuerza" }
  },
  {
    "_id": "19848252B",
    "datos_personales": { "nombre": "Alexandra", "turno": "Mañana", "salario": 1691.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Especialista en crossfit",
      "clases_dirigidas": [
        { "nombre_clase": "Boxeo", "hora_inicio": "11:00:00", "dia_semana": "Miércoles" }
      ]
    }
  },
  {
    "_id": "19144273T",
    "datos_personales": { "nombre": "Lara", "turno": "Tarde", "salario": 1534.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Entrenador personal",
      "clases_dirigidas": [
        { "nombre_clase": "Pilates", "hora_inicio": "09:30:00", "dia_semana": "Martes" }
      ]
    }
  },
  {
    "_id": "71004105C",
    "datos_personales": { "nombre": "Juan José", "turno": "Tarde", "salario": 1559.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Entrenador de fuerza" }
  },
  {
    "_id": "62605684N",
    "datos_personales": { "nombre": "Inés", "turno": "Tarde", "salario": 1614.00 },
    "puesto": "Entrenador",
    "responsabilidades": { "especialidad": "Especialista en crossfit" }
  },
  {
    "_id": "37401294A",
    "datos_personales": { "nombre": "Emiliano", "turno": "Mañana", "salario": 1746.00 },
    "puesto": "Entrenador",
    "responsabilidades": {
      "especialidad": "Psicólogo deportivo",
      "clases_dirigidas": [
        { "nombre_clase": "Spinning", "hora_inicio": "17:00:00", "dia_semana": "Jueves" }
      ]
    }
  }
]);