<?php
header('Content-Type: application/json');

try {
    $conn = new PDO('mysql:host=localhost;dbname=gimnasio;charset=utf8', 'root', '');
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode(["error" => "Conexión fallida: " . $e->getMessage()]);
    exit;
}

  if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

try {


// Sesiones de hoy en adelante
$sql = "
SELECT 
    S.nombre_clase AS clase,
    S.sala,
    SALA.capacidad AS max_plazas,
    S.fecha,
    S.hora_inicio,
    S.hora_fin,
    (SELECT COUNT(*) FROM ASISTE_A A 
    WHERE A.nombre_clase = S.nombre_clase 
    AND A.sala = S.sala 
    AND A.fecha = S.fecha 
    AND A.hora_inicio = S.hora_inicio) AS ocupadas,
    GROUP_CONCAT(CONCAT(EM.nombre, ' ', EM.apellidos) SEPARATOR ', ') AS entrenadores
FROM SESION S
JOIN SALA ON S.sala = SALA.nombre_sala
    JOIN IMPARTE I ON S.nombre_clase = I.nombre_clase
                  AND S.sala = I.sala
                  AND S.fecha = I.fecha
                  AND S.hora_inicio = I.hora_inicio
                  JOIN ENTRENADOR E ON I.dni_entrenador = E.dni
JOIN EMPLEADO EM using(dni)
WHERE S.fecha >= CURDATE()
GROUP BY S.nombre_clase, S.sala, S.fecha, S.hora_inicio
ORDER BY S.fecha, S.hora_inicio
";

$res = $conn->query($sql);
$clases = $res->fetchAll(PDO::FETCH_ASSOC);

echo json_encode($clases);

} catch (Exception $e) {
    echo json_encode(["error" => "Error en la consulta: " . $e->getMessage()]);
    exit;
}

$conn = null;
