<?php
header('Content-Type: application/json');
try {
    $conn = new PDO('mysql:host=localhost;dbname=gimnasio;charset=utf8', 'root', '');
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode(["ok" => false, "mensaje" => "Conexión fallida: " . $e->getMessage()]);
    exit;
}


  if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

$dni = $_GET['dni'] ?? null;


try {
    $sql = "
        SELECT 
            A.tipo,
            A.nivel,
            A.fecha_comienzo,
            A.estado,
            A.duracion_semana,
            CONCAT(EM.nombre, ' ', EM.apellidos) AS entrenador
        FROM ASIGNA A
        JOIN ENTRENADOR E ON A.dni_entrenador = E.dni
        JOIN EMPLEADO EM ON E.dni = EM.dni
        WHERE A.dni_miembro = ?
        ORDER BY A.fecha_comienzo DESC;
    ";

    $stmt = $conn->prepare($sql);
    $stmt->execute([$dni]);
    $rutinas = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode([
        "ok" => true,
        "rutinas" => $rutinas
    ]);

} catch (PDOException $e) {
    echo json_encode(["ok" => false, "mensaje" => "Error en la consulta: " . $e->getMessage()]);
}
    $conn = null;
