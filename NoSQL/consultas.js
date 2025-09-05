//Operaciones de consulta basicas
//1 Numero de miembros que han realizado pagos con monto entre 30 y 100 euros, sin tener membresía de tipo "Estudiante"
db.miembros.count({
  pagos: {
    $elemMatch: {monto: { $gte: 20, $lt: 100 }
    }},
  "membresias.modalidad": { $ne: "Estudiante" }
});


//2 Informacion personal de los entrenadores que imparten clases los lunes antes de mediodia.
db.empleado.find({
  puesto: "Entrenador",
  "responsabilidades.clases_dirigidas": {
    $elemMatch: {
      dia_semana: "Lunes",
      hora_inicio: { $lt: "12:00:00" }}
  }},
  {_id: 0,
  "datos_personales": 1,
  "responsabilidades.clases_dirigidas": 1
});


//3. Miembros cuyo nombre empieza y termina en "a", o empieza por "m" y su apellido empieza por "c", con una rutina asignada de nivel principiante y/o avanzado
db.miembros.find({
    "rutinas_asignadas":{$elemMatch: {
        "nivel":{
            $in:["Principiante", "Avanzado"] } }
    },
  $or: [
    { "datos_personales.nombre": { $regex: /^a.*a$/i } },
    {
      $and: [
        { "datos_personales.nombre": { $regex: /^m/i } },
        { "datos_personales.apellidos": { $regex: /^a/i } }]
    }]
});


//4 Últimos 3 miembros dados de alta antes de septiembre de 2024, los cuales hayan pagado usando todos los metodos aceptados. 
//Sin contar el último y ordenados por fecha de alta descendente.
db.miembros.find({ 
    "fecha_alta": { $lt: ISODate("2024-09-01") },
    "pagos.metodo_pago":{$all:["Transferencia", "Tarjeta","Efectivo"]}
})
  .sort({ "fecha_alta": -1 })
  .limit(3)
  .skip(1);
  
//5 Empleados que no han sido asignados a ninguna sala de limpieza ni a ninguna clase. 
db.empleado.find({
  $nor: [
    { "responsabilidades.salas_asignadas": { $exists: true } },
    { "responsabilidades.clases_dirigidas": { $exists: true } }]
});

//6 Salas que tengan equipos y que ninguno tenga por marca Technogym o Pure Strength 
db.instalaciones.find({
  "equipos": { 
    $exists: true, 
  },
  "equipos.marca": { 
    $nin: ["Technogym", "Pure Strength"]
  }
});


//Manipulación de datos
//7 Insercion de dos nuevos miembros
db.miembros.insertMany([
  {
    "_id": "85274196R",
    "datos_personales": {
      "nombre": "Lorena",
      "apellidos": "Ruiz Márquez",
      "fecha_nacimiento": ISODate("1985-03-12T00:00:00Z"),
      "telefono": "654123987",
      "direccion": "Calle Flor de Lis 23"
    },
    "fecha_alta": ISODate("2025-01-10T00:00:00Z"),
    "pagos": [
      {
        "fecha": ISODate("2025-01-15T00:00:00Z"),
        "monto": 39.99,
        "concepto": "Mensualidad de gimnasio",
        "metodo_pago": "Tarjeta"
      }
    ],
    "membresias": [
      {
        "fecha_alta": ISODate("2025-01-10T00:00:00Z"),
        "modalidad": "Premium",
        "periodicidad": "Mensual",
      }
    ]
  },
  {
    "_id": "96325874K",
    "datos_personales": {
      "nombre": "Daniel",
      "apellidos": "Navarro Gómez",
      "fecha_nacimiento": ISODate("1999-07-08T00:00:00Z"),
      "telefono": "677889900",
      "direccion": "Avda. Jardines del Valle 12"
    },
    "fecha_alta": ISODate("2025-02-02T00:00:00Z"),
    "pagos": [
      {
        "fecha": ISODate("2025-02-05T00:00:00Z"),
        "monto": 24.99,
        "concepto": "Mensualidad de gimnasio",
        "metodo_pago": "Efectivo"
      }
    ],
    "membresias": [
      {
        "fecha_alta": ISODate("2025-02-02T00:00:00Z"),
        "modalidad": "Estudiante",
        "periodicidad": "Mensual",
      }
    ],
    "rutinas_asignadas": [
      {
        "nivel": "Principiante",
        "tipo": "Entrenamiento funcional básico",
        "dni_entrenador": "71456547O",
        "fecha_comienzo": ISODate("2025-02-10T00:00:00Z"),
        "estado": "En progreso",
        "duracion_semana": 4
      }
    ]
  }
]);

//8 Eliminar la direccion de los miembros que vivan en avenidas o calles
db.miembros.updateMany(
  { "datos_personales.direccion": { $regex: "^(Calle|Avda\\.)" } },
  { $unset: { "datos_personales.direccion": "" } 
});

//9 Renombrar el campo turno a horario en todos los empleados:
db.empleado.updateMany({}, { $rename: { "datos_personales.turno": "datos_personales.horario" } });

//10 Eliminar todos los empleados de mantenimiento con salario inferior a 1300:
db.empleado.deleteMany({
  puesto: "Mantenimiento",
  "datos_personales.salario": { $lt: 1300 }
});


//Pipeline agregaciones
//11 Total invertido por proveedor en equipos de todas las salas:
db.instalaciones.aggregate([
  { $unwind: "$equipos" },
  { $group: {
    _id: "$equipos.dni_proveedor",
    total_importe: { $sum: "$equipos.importe" },
    total_equipos: { $sum: 1 }
  }},
  { $sort: { total_importe: -1 } }
]);



//12 Salario promedio redondeado por cada tipo de empleado, además del maximo y el minimo
db.empleado.aggregate([
  { $group: {
      "_id": "$puesto",
      "salario_promedio": { $avg: "$datos_personales.salario" },
      "maximo": { $max: "$datos_personales.salario" },
      "minimo": { $min: "$datos_personales.salario" }
    }},
  { $project: {
      "_id": 0,
      "puesto": "$_id",
      "salario_promedio_redondeado": { $ceil: "$salario_promedio" },
      "maximo": 1,
      "minimo": 1
    }}
]);



//13 Número de atenciones por recepcionista junto sus motivos. Además se proporcionará una bonificacion al salario proporcional al numero de atenciones realizada
db.empleado.aggregate([
  { $match: { puesto: "Recepcionista" } },
  { $unwind: "$responsabilidades.atenciones" },
  { $group: {
      _id: "$_id",
      datos_personales: { $first: "$datos_personales" },
      salario: { $first: "$datos_personales.salario" },
      total_atenciones: { $sum: 1 },
      motivos: { $push: "$responsabilidades.atenciones.motivo" }
    }},
  { $project: {
      _id: 0,
      datos_personales: 1,
      total_atenciones: 1,
      motivos: 1,
      salario_con_bonificacion: {
        $multiply: ["$salario",{ $add: [1, { $divide: ["$total_atenciones", 100] }]}]
      }
    }}
]);

//14 Equipos con más de una reparación, mostrando la cantidad junto a la primera y ultima fecha de reparacion:
db.instalaciones.aggregate([
  { $unwind: "$equipos" },
  { $match: { "equipos.reparaciones.1": { $exists: true } } },
  { $project: {
      "_id": 0,
      "sala": "$_id",
      "equipo": "$equipos._id",
      "total_reparaciones": { $size: "$equipos.reparaciones" },
      "primera_fecha": { $min: "$equipos.reparaciones.fecha" },
      "ultima_fecha": { $max: "$equipos.reparaciones.fecha" }
    } 
  }
]);


// 15 Número total de asistencias por clase, ordenadas por promedio de calificacion y asistencias, en caso de que haya. 
//Mostrando la cantidad de maximas calficaciones y los comentarios que han habido
db.miembros.aggregate([
  { $match: { 
      "asistencias_a_clases.calificacion": { $ne: null },
      "asistencias_a_clases.nombre_clase": { $exists: true, $ne: "" } 
    }},
  { $unwind: "$asistencias_a_clases" },
  {$group: {
      _id: "$asistencias_a_clases.nombre_clase",
      "total_asistencias": { $sum: 1 },
      "promedio_calificacion": { $avg: "$asistencias_a_clases.calificacion" },
      "calificaciones_maximas": { 
        $sum: {$cond: [ 
            { $eq: ["$asistencias_a_clases.calificacion", 5] }, 
            1, 
            0 ] } 
        },
      "comentarios": { $push: "$asistencias_a_clases.comentario" }} 
  },
  {$sort: { "promedio_calificacion": -1, "total_asistencias": -1 } },
  {$project: {
      "_id": 1,
      "total_asistencias": 1,
      "promedio_calificacion": 1,
      "calificaciones_maximas": 1,
      "comentarios": 1
    }}
]);

db.empleado.aggregate([
    {$match:{"responsabilidades.reparaciones_realizadas":{$exists:true}}},
    {$unwind:"$responsabilidades.reparaciones_realizadas"},
    {$group:{_id:"$responsabilidades.reparaciones_realizadas.sala"}}
])


db.empleado.aggregate([
    {$match:{"responsabilidades.reparaciones_realizadas":{$exists:true}}},
    {$unwind:"$responsabilidades.reparaciones_realizadas"},
    {$group:{_id:"$responsabilidades.reparaciones_realizadas.sala", total:{$sum:1}}}
    {$project:{_id:1,total:1 }}
])

//16 numero de equipos por sala, junto a su importe total y medio
db.instalaciones.aggregate([
  { $unwind: "$equipos" },
  { $group: {
      "_id": "$_id",
      "total_equipos": { $sum: 1 },
      "importe_total": { $sum: "$equipos.importe" },
      "importe_promedio": { $avg: "$equipos.importe" },
      "total_reparaciones": {
        $sum: {$cond: [
            { $isArray: "$equipos.reparaciones" },
            { $size: "$equipos.reparaciones" },
            0]}
      }
  }},
  { $project: {
      "_id": 0,
      "sala": "$_id",
      "total_equipos": 1,
      "importe_total": 1,
      "importe_promedio": { $round: ["$importe_promedio", 2] }
      
  }},
  { $sort: { "sala": 1 } }
]);



