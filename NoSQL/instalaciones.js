//salas
db.instalaciones.insertMany([
  {
    "_id": "Vestuario Masculino",
    "capacidad": 40,
    "dni_mantenimiento": "34782057Z",
  },
  {
    "_id": "Vestuario Femenino",
    "capacidad": 40,
    "dni_mantenimiento": "22251966T",
  },
  {
    "_id": "Sala agility",
    "capacidad": 20,
    "dni_mantenimiento": "42194635I",
    "clases": [
      {
        "nombre": "Yoga",
        "hora_inicio": "08:00:00",
        "hora_fin": "09:00:00",
        "dia_semana": "Lunes"
      },
      {
        "nombre": "Pilates",
        "hora_inicio": "09:30:00",
        "hora_fin": "10:30:00",
        "dia_semana": "Martes"
      },
      {
        "nombre": "Boxeo",
        "hora_inicio": "11:00:00",
        "hora_fin": "12:00:00",
        "dia_semana": "Miércoles"
      },
      {
        "nombre": "Zumba",
        "hora_inicio": "18:30:00",
        "hora_fin": "19:30:00",
        "dia_semana": "Viernes"
      }
    ]
  }
]);

//sala speed
db.instalaciones.insertMany([
  {
    "_id": "Sala speed",
    "capacidad": 15,
    "dni_mantenimiento": "34782057Z",
    "clases": [
      {
        "nombre": "Spinning",
        "hora_inicio": "17:00",
        "hora_fin": "18:00",
        "dia_semana": "Jueves"
      },
      {
        "nombre": "Spinning",
        "hora_inicio": "14:00",
        "hora_fin": "15:00",
        "dia_semana": "Lunes"
      }
    ],
    "equipos": [
        { 
            "_id": { "numero": 1, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 1, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },
            "reparaciones": [
              {
                "dni_mantenimiento": "42194635I",
                "descripcion": "Revisión de discos y ajuste de resistencia",
                "fecha": ISODate("2024-10-01T00:00:00Z")
              },
              {
                "dni_mantenimiento": "34782057Z",
                "descripcion": "Lubricación general de caminadoras estáticas",
                "fecha": ISODate("2024-11-02T00:00:00Z")
              },
              {
                "dni_mantenimiento": "42194635I",
                "descripcion": "Ajuste de sujecion",
                "fecha": ISODate("2024-12-02T00:00:00Z")
              },
              {
                "dni_mantenimiento": "34782057Z",
                "descripcion": "Revision",
                "fecha": ISODate("2024-12-22T00:00:00Z")
              }
    ],

        },
        { 
            "_id": { "numero": 1, "nombre": "Elíptica" }, 
            "marca": "Life Strength", 
            "importe": 2000, 
            "dni_proveedor": "34567890C", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 2, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 2, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 2, "nombre": "Elíptica" }, 
            "marca": "Life Strength", 
            "importe": 2000, 
            "dni_proveedor": "34567890C", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 3, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 3, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 3, "nombre": "Elíptica" }, 
            "marca": "Life Strength", 
            "importe": 2000, 
            "dni_proveedor": "34567890C", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 4, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },
            "reparaciones": [
              {
                "dni_mantenimiento": "34782057Z",
                "descripcion": "Revisión y ajuste de resistencia",
                "fecha": ISODate("2024-12-01T00:00:00Z")
              },
              {
                "dni_mantenimiento": "42194635I",
                "descripcion": "Lubricación",
                "fecha": ISODate("2024-12-30T00:00:00Z")
              }
    ],

        },
        { 
            "_id": { "numero": 4, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 4, "nombre": "Elíptica" }, 
            "marca": "Life Strength", 
            "importe": 2000, 
            "dni_proveedor": "34567890C", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 5, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        {       
            "_id": { "numero": 5, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 5, "nombre": "Elíptica" }, 
            "marca": "Life Strength", 
            "importe": 2000, 
            "dni_proveedor": "34567890C", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 6, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 6, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 7, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 7, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 8, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "12345678A", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 8, "nombre": "Caminadora" }, 
            "marca": "Life Strength", 
            "importe": 2500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        },
        { 
            "_id": { "numero": 9, "nombre": "Bicicleta" }, 
            "marca": "Technogym", 
            "importe": 1500, 
            "dni_proveedor": "23456789B", 
            "tipo": "Maquina",
            "detalles": { 
                "tipo_maquina": "Cardio"
            },

        }
    ]
  }
])

//sala musculacion
db.instalaciones.insertMany([
    {
        "_id": "musculacion",
        "capacidad": 30,
        "dni_mantenimiento": "34782057Z",
        "equipos": [
            {
                "_id": { "numero": 1, "nombre": "Abdominales" },
                "marca": "Technogym",
                "importe": 2200,
                "dni_proveedor": "01234567J",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Integrada", "limite_peso": 120.00 },
                "reparaciones": [
                {
                    "dni_mantenimiento": "34782057Z",
                    "descripcion": "Reparación del sistema hidráulico de abductores",
                    "fecha": ISODate("2024-10-01T10:30:00Z")
                    
                }
                ,
                    {
                    "dni_mantenimiento": "42194635I",
                    "descripcion": "Revision",
                    "fecha": ISODate("2024-11-11T10:30:00Z")
                    
                },
                {
                    "dni_mantenimiento": "42194635I",
                    "descripcion": "Ajuste del sistema de carga",
                    "fecha": ISODate("2024-12-21T10:30:00Z")
                }
                
                ]
            },
            {
                "_id": { "numero": 1, "nombre": "Abductores" },
                "marca": "Technogym",
                "importe": 2800,
                "dni_proveedor": "89012345H",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Integrada", "limite_peso": 60.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Aductores" },
                "marca": "Technogym",
                "importe": 2800,
                "dni_proveedor": "89012345H",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Integrada", "limite_peso": 60.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Banco" },
                "marca": "Technogym",
                "importe": 100,
                "dni_proveedor": "77932751B",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Cardio"},
    
            },
            {
                "_id": { "numero": 1, "nombre": "Extensión cuádriceps" },
                "marca": "Technogym",
                "importe": 2400,
                "dni_proveedor": "12345678A",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Integrada", "limite_peso": 150.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Gemelos" },
                "marca": "Technogym",
                "importe": 2300,
                "dni_proveedor": "34567890C",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Discos", "limite_peso": 300.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Hip-thrust" },
                "marca": "Technogym",
                "importe": 2500,
                "dni_proveedor": "23456789B",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Discos", "limite_peso": 200.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Leg curl" },
                "marca": "Technogym",
                "importe": 2300,
                "dni_proveedor": "45678901D",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Discos", "limite_peso": 220.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Máquina de remos" },
                "marca": "Technogym",
                "importe": 2300,
                "dni_proveedor": "67890123F",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Integrada", "limite_peso": 100.00 },
                "reparaciones": [
                {
                    "dni_mantenimiento": "34782057Z",
                    "descripcion": "Revisión de discos y ajuste de resistencia",
                    "fecha": ISODate("2024-10-11T10:30:00Z")
                }]
            },
            {
                "_id": { "numero": 1, "nombre": "Peck-deck invertido" },
                "marca": "Technogym",
                "importe": 2700,
                "dni_proveedor": "67890123F",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Integrada", "limite_peso": 60.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Polea" },
                "marca": "Life Strength",
                "importe": 2100,
                "dni_proveedor": "78901234G",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Mixta", "tipo_carga": "Discos", "limite_peso": 80.00 },
    
            },
            {
                "_id": { "numero": 1, "nombre": "Prensa de piernas" },
                "marca": "Technogym",
                "importe": 3000,
                "dni_proveedor": "45678901D",
                "tipo": "Maquina",
                "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 500.00 },
    
            },
                {
                    "_id": { "numero": 1, "nombre": "Press de banca" },
                    "marca": "Pure Strength",
                    "importe": 2500,
                    "dni_proveedor": "56789012E",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 250.00 },
        
                },
                {
                    "_id": { "numero": 1, "nombre": "Press militar" },
                    "marca": "Life Strength",
                    "importe": 2600,
                    "dni_proveedor": "90123456I",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 100.00 },
                    "reparaciones": [
                    {
                        "dni_mantenimiento": "42194635I",
                        "descripcion": "Mantenimiento preventivo y ajuste de peso",
                        "fecha": ISODate("2024-11-01T10:30:00Z")
                    }]
                },
                {
                    "_id": { "numero": 1, "nombre": "Rack sentadillas" },
                    "marca": "Technogym",
                    "importe": 2800,
                    "dni_proveedor": "78901234G",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 500.00 },
        
                },
                {
                    "_id": { "numero": 1, "nombre": "Smith machine" },
                    "marca": "Pure Strength",
                    "importe": 3000,
                    "dni_proveedor": "89012345H",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 500.00 },
        
                },
                {
                    "_id": { "numero": 1, "nombre": "Tracción dorsal" },
                    "marca": "Pure Strength",
                    "importe": 2500,
                    "dni_proveedor": "56789012E",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 150.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Banco" },
                    "marca": "Technogym",
                    "importe": 100,
                    "dni_proveedor": "77932751B",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Cardio"},
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Extensión cuádriceps" },
                    "marca": "Technogym",
                    "importe": 2400,
                    "dni_proveedor": "12345678A",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Aislamiento", "tipo_carga": "Integrada", "limite_peso": 150.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Máquina de remos" },
                    "marca": "Technogym",
                    "importe": 2300,
                    "dni_proveedor": "67890123F",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Integrada", "limite_peso": 100.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Polea" },
                    "marca": "Life Strength",
                    "importe": 2100,
                    "dni_proveedor": "78901234G",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Mixta", "tipo_carga": "Discos", "limite_peso": 80.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Prensa de piernas" },
                    "marca": "Technogym",
                    "importe": 3000,
                    "dni_proveedor": "45678901D",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 500.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Press de banca" },
                    "marca": "Pure Strength",
                    "importe": 2500,
                    "dni_proveedor": "56789012E",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 250.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Press militar" },
                    "marca": "Life Strength",
                    "importe": 2600,
                    "dni_proveedor": "90123456I",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 100.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Rack sentadillas" },
                    "marca": "Technogym",
                    "importe": 2800,
                    "dni_proveedor": "78901234G",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 500.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Smith machine" },
                    "marca": "Pure Strength",
                    "importe": 3000,
                    "dni_proveedor": "89012345H",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 500.00 },
        
                },
                {
                    "_id": { "numero": 2, "nombre": "Tracción dorsal" },
                    "marca": "Pure Strength",
                    "importe": 2500,
                    "dni_proveedor": "56789012E",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 150.00 },
        
                },
                {
                    "_id": { "numero": 3, "nombre": "Banco" },
                    "marca": "Technogym",
                    "importe": 100,
                    "dni_proveedor": "77932751B",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Cardio"},
        
                },
                {
                    "_id": { "numero": 3, "nombre": "Máquina de remos" },
                    "marca": "Technogym",
                    "importe": 2300,
                    "dni_proveedor": "67890123F",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Integrada", "limite_peso": 100.00 },
        
                },
                {
                    "_id": { "numero": 3, "nombre": "Polea" },
                    "marca": "Life Strength",
                    "importe": 2100,
                    "dni_proveedor": "78901234G",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Mixta", "tipo_carga": "Discos", "limite_peso": 80.00 },
                    "reparaciones": [
                        {
                            "dni_mantenimiento": "22251966T",
                            "descripcion": "Reemplazo de cables y ajuste de polea",
                            "fecha": ISODate("2024-12-18T18:30:00Z")
                        },
                        {
                            "dni_mantenimiento": "12345678X",
                            "descripcion": "Cambio de pantalla táctil",
                            "fecha": ISODate("2024-09-01T10:40:00Z")}]
                },
                {
                    "_id": { "numero": 3, "nombre": "Press de banca" },
                    "marca": "Pure Strength",
                    "importe": 2500,
                    "dni_proveedor": "56789012E",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Compuesta", "tipo_carga": "Discos", "limite_peso": 250.00 },
        
                },
                {
                    "_id": { "numero": 4, "nombre": "Banco" },
                    "marca": "Technogym",
                    "importe": 100,
                    "dni_proveedor": "77932751B",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Cardio" },
        
                },
                {
                    "_id": { "numero": 4, "nombre": "Polea" },
                    "marca": "Life Strength",
                    "importe": 2100,
                    "dni_proveedor": "78901234G",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Mixta", "tipo_carga": "Discos", "limite_peso": 80.00 },
        
                },
                {
                    "_id": { "numero": 5, "nombre": "Banco" },
                    "marca": "Technogym",
                    "importe": 100,
                    "dni_proveedor": "77932751B",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Cardio"},
        
                },
                {
                    "_id": { "numero": 5, "nombre": "Polea" },
                    "marca": "Life Strength",
                    "importe": 2100,
                    "dni_proveedor": "78901234G",
                    "tipo": "Maquina",
                    "detalles": { "tipo_maquina": "Mixta", "tipo_carga": "Discos", "limite_peso": 80.00 },
        
                }
            ]
        }
])

//sala peso libre
db.instalaciones.insertMany([
  {
    "_id": "Pesos libres",
    "dni_mantenimiento": "22251966T",
    "capacidad": 25,
    "equipos": [
      // Barras olímpicas
      { "_id": { "numero": 1, "nombre": "Barra olímpica" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "78901234G", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 20 }, "reparaciones": [] },
      { "_id": { "numero": 2, "nombre": "Barra olímpica" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "78901234G", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 20 }, "reparaciones": [] },
      { "_id": { "numero": 3, "nombre": "Barra olímpica" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "78901234G", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 20 }, "reparaciones": [] },
      { "_id": { "numero": 4, "nombre": "Barra olímpica" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "78901234G", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 20 }, "reparaciones": [] },
      { "_id": { "numero": 5, "nombre": "Barra olímpica" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "78901234G", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 20 }, "reparaciones": [] },

      // Barras ez
      { "_id": { "numero": 1, "nombre": "Barra ez" }, "marca": "Pure strength", "importe": 30, "dni_proveedor": "89012345H", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 7 }, "reparaciones": [] },
      { "_id": { "numero": 2, "nombre": "Barra ez" }, "marca": "Pure strength", "importe": 30, "dni_proveedor": "89012345H", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 7 }, "reparaciones": [] },

      // Discos
      { "_id": { "numero": 1, "nombre": "Disco" }, "marca": "Pure strength", "importe": 20, "dni_proveedor": "90123456I", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 2.5 }, "reparaciones": [] },
      { "_id": { "numero": 7, "nombre": "Disco" }, "marca": "Pure strength", "importe": 20, "dni_proveedor": "01234567J", "tipo": "Peso Libre", "detalles": { "material": "Hierro", "peso": 2.5 }, "reparaciones": [] },
      { "_id": { "numero": 13, "nombre": "Disco" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "01234567J", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 5 }, "reparaciones": [] },
      { "_id": { "numero": 27, "nombre": "Disco" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "23456789B", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 5 }, "reparaciones": [] },
      { "_id": { "numero": 33, "nombre": "Disco" }, "marca": "Pure strength", "importe": 60, "dni_proveedor": "23456789B", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 10 }, "reparaciones": [] },

      // Mancuernas
      { "_id": { "numero": 1, "nombre": "Mancuerna" }, "marca": "Pure strength", "importe": 10, "dni_proveedor": "45678901D", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 5 }, "reparaciones": [] },
      { "_id": { "numero": 2, "nombre": "Mancuerna" }, "marca": "Pure strength", "importe": 12, "dni_proveedor": "45678901D", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 7.5 }, "reparaciones": [] },
      { "_id": { "numero": 3, "nombre": "Mancuerna" }, "marca": "Pure strength", "importe": 15, "dni_proveedor": "45678901D", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 10 }, "reparaciones": [] },
      { "_id": { "numero": 7, "nombre": "Mancuerna" }, "marca": "Pure strength", "importe": 30, "dni_proveedor": "45678901D", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 20 }, "reparaciones": [] },
      { "_id": { "numero": 9, "nombre": "Mancuerna" }, "marca": "Pure strength", "importe": 40, "dni_proveedor": "45678901D", "tipo": "Peso Libre", "detalles": { "material": "Caucho", "peso": 25 }, "reparaciones": [] }
    ]
  }
]);