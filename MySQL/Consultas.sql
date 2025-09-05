USE gimnasio;

-- 1 Obtener el salario promedio de las especialidades de entrenador que sean superior a la media.
SELECT E.especialidad, AVG(EMP.salario) AS salario_promedio
FROM ENTRENADOR E
JOIN EMPLEADO EMP using(dni)
GROUP BY E.especialidad
HAVING AVG(EMP.salario) > (
    SELECT AVG(EMP2.salario)
    FROM EMPLEADO EMP2
    JOIN ENTRENADOR E2 ON EMP2.dni = E2.dni
) 
ORDER BY salario_promedio DESC;


-- 2 Nombre y apellidos de los empleados que trabajen en turno de tarde cuyo nombre empiece 
-- en 'M' o su apellido acabe en 'a', pero solo si hay al menos otro empleado con el mismo nombre

-- Ejemplo con any y con exists
SELECT E.dni, E.nombre, E.apellidos, E.turno
FROM EMPLEADO E
WHERE E.turno = 'Tarde'
AND (E.nombre LIKE 'M%' OR E.apellidos LIKE '%a')
AND EXISTS (
    SELECT 2 
    FROM EMPLEADO E2
    WHERE E2.nombre = E.nombre
    AND E2.dni <> E.dni
);

SELECT E.dni, E.nombre, E.apellidos, E.turno
FROM EMPLEADO E
WHERE E.turno = 'Tarde'
AND (E.nombre LIKE 'M%' OR E.apellidos LIKE '%a')
AND E.nombre = ANY (
    SELECT E2.nombre
    FROM EMPLEADO E2
    WHERE E2.nombre = E.nombre
    AND E2.dni <> E.dni
);


-- 3 Máquinas con limite de peso mayor al promedio y que han tenido que ser reparadas al menos una vez
SELECT M.codigo, M.tipo_maquina, COALESCE(M.limite_peso, 0) AS limite_peso
FROM MAQUINA M
WHERE COALESCE(M.limite_peso, 0) > (
    SELECT AVG(COALESCE(limite_peso, 0)) FROM MAQUINA
)
AND EXISTS (
    SELECT 1 FROM REPARACION R
    WHERE R.codigo_maquina = M.codigo
);

-- 4 DNI, nombre y apellidos de los recepcionistas que atendieron más de 7 casos de atención al cliente, ordenados por mayor cantidad de atenciones. 
SELECT E.dni, E.nombre, E.apellidos, COUNT(A.id_atencion) AS total_atenciones
FROM RECEPCIONISTA R
JOIN ATIENDE A ON R.dni = A.dni_recepcionista
JOIN EMPLEADO E USING(dni)
GROUP BY E.dni, E.nombre, E.apellidos
HAVING COUNT(A.id_atencion) > 7
ORDER BY total_atenciones DESC;

-- 5 Peso total de cada tipo (material) de pesas y discos, en orden descendente
SELECT
    CASE
        WHEN codigo LIKE 'DIS%' THEN 'Disco'
        WHEN codigo LIKE 'MAN%' THEN 'Mancuerna'
    END AS tipo_equipo,
    material,
    SUM(peso) AS total_peso
FROM PESO_LIBRE
WHERE (codigo LIKE 'DIS%' OR codigo LIKE 'MAN%')  
GROUP BY tipo_equipo, material
ORDER BY total_peso DESC;

-- 6 Cuántos miembros pertenecen a cada modalidad de membresía
SELECT 
    M.modalidad,
    M.periodicidad,
    COUNT(dni_miembro) AS cantidad_miembros
FROM MEMBRESIA M
GROUP BY M.modalidad, M.periodicidad
ORDER BY cantidad_miembros DESC;

-- 7 Numero de pagos y cantidad recibida de cada combinacion entre modalidad periodicidad, ordenados por rentabilidad
SELECT 
    M.modalidad,
    M.periodicidad,
    COUNT(P.identificador) AS cantidad_pagos,
    SUM(P.monto) AS total_ingresos
FROM PAGO P
JOIN MEMBRESIA M ON P.dni_miembro = M.dni_miembro
GROUP BY M.modalidad, M.periodicidad
ORDER BY total_ingresos DESC;

-- 8 Mes en el que más miembros se apuntaron
SELECT MONTH(fecha_alta) AS mes, COUNT(*) AS total_inscripciones
FROM MIEMBRO
GROUP BY MONTH(fecha_alta)
ORDER BY total_inscripciones DESC
LIMIT 1;

-- 9 Encontrar el proveedor que ha vendido equipos a los que han habido que hacer más reparaciones 
SELECT 
    P.dni AS dni_proveedor,
    P.nombre AS nombre_proveedor,
    P.apellidos AS apellidos_proveedor,
    COUNT(R.id_reparacion) AS total_reparaciones
FROM PROVEEDOR P
JOIN EQUIPO E ON P.dni = E.dni_proveedor
JOIN REPARACION R ON E.codigo = R.codigo_maquina
GROUP BY P.dni, P.nombre, P.apellidos
ORDER BY total_reparaciones DESC
LIMIT 1;

-- 10 Proveedores que han suministrado más equipos de cada marca y el importe total
SELECT 
    E.marca,
    P.dni AS dni_proveedor,
    P.nombre AS nombre_proveedor,
    P.apellidos AS apellidos_proveedor,
    SUM(E.importe) AS importe_total
FROM PROVEEDOR P
JOIN EQUIPO E ON P.dni = E.dni_proveedor
GROUP BY E.marca, P.dni, P.nombre, P.apellidos
HAVING SUM(E.importe) = (
    SELECT MAX(importe_total)
    FROM (
        SELECT 
            E1.marca,
            P1.dni AS dni_proveedor,
            SUM(E1.importe) AS importe_total
        FROM PROVEEDOR P1
        JOIN EQUIPO E1 ON P1.dni = E1.dni_proveedor
        GROUP BY E1.marca, P1.dni
    ) AS subconsulta
    WHERE subconsulta.marca = E.marca
)
ORDER BY E.marca;

-- 11 Cantidad de equipos del gimnasio, con su importe total, la primera y última fecha de compra. Mostar solo los 5
-- primeros con mayor cantidad, la cual debe ser mayor o igual que 5 y los que hayan costado menos de 20000 en total
SELECT 
    nombre,
    COUNT(*) AS cantidad_total,  
    SUM(importe) AS importe_total,  
    MIN(fecha) AS primera_compra, 
    MAX(fecha) AS ultima_compra  
FROM EQUIPO
GROUP BY nombre
HAVING 
    SUM(importe) < 20000  
    AND COUNT(*) >= 5 
ORDER BY cantidad_total DESC
LIMIT 5;

-- 12 Información de máquinas que requieren discos y superan el peso límite medio:
SELECT *
FROM MAQUINA
WHERE
    tipo_carga = 'Discos' 
    AND limite_peso > (
        SELECT AVG(limite_peso)
        FROM MAQUINA
);

-- 13 Equipos que están rotos o en reparacion, pero solo si han estado en una sala con una capacidad superior a 25
SELECT E.nombre AS tipo_equipo, E.estado, E.nombre_sala
FROM EQUIPO E
WHERE E.estado IN ('Roto', 'En reparacion')
AND EXISTS (
    SELECT 1 
    FROM SALA S
    WHERE S.nombre_sala = E.nombre_sala
    AND S.capacidad > 25
);

-- 14 Cantidad de reparaciones de cada tipo específico de máquina
SELECT 
    M.tipo_maquina,
    COUNT(R.id_reparacion) AS cantidad_reparaciones
FROM REPARACION R
JOIN MAQUINA M ON R.codigo_maquina = M.codigo
JOIN EQUIPO E ON M.codigo = E.codigo
GROUP BY M.tipo_maquina
ORDER BY cantidad_reparaciones DESC;

-- 15 Crear una tabla con los miembros que tienen una membresía Premium y su fecha de inscripción.
CREATE TABLE PREMIUM_PRIMER_TIMESTRE AS
SELECT M.dni, M.nombre, M.apellidos, M.fecha_alta
FROM MIEMBRO M
JOIN MEMBRESIA MB ON M.dni = MB.dni_miembro
WHERE MB.modalidad = 'Premium'
AND M.fecha_alta BETWEEN '2024-07-01' AND '2024-09-30';



################ 
-- Actualizacion

-- 16. Cambiar el tipo de modalidad y periodicidad del miembro con dni 97365377S

UPDATE MEMBRESIA
SET modalidad = 'Premium', periodicidad = 'Anual'
WHERE dni_miembro = '97365377S';

-- 17. Debido a un error en el calculo del limite de peso en las maquinas de la marca de Technogym con tipo de carga por 
-- discos, se ha reducido el limite en un 20%

SET SQL_SAFE_UPDATES = 0;

UPDATE MAQUINA
SET limite_peso = limite_peso * 0.8
WHERE limite_peso IS NOT NULL
AND codigo IN (
    SELECT codigo
    FROM EQUIPO
    WHERE marca = 'Technogym'
AND tipo_carga = 'Discos');

SET SQL_SAFE_UPDATES = 1;
