<?php
header('Content-Type: application/json');

try {
    $conn = new PDO('mysql:host=localhost;dbname=gimnasio;charset=utf8', 'root', '');
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode([
        "ok" => false,
        "mensaje" => "Conexión fallida: " . $e->getMessage()
    ]);
    exit;
}

// GET: devolver reservas del usuario
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $dni = $_GET['dni'] ?? null;

    if (!$dni) {
        echo json_encode([
            "ok" => false,
            "mensaje" => "DNI no proporcionado"
        ]);
        exit;
    }

    try {
        $stmt = $conn->prepare("
            SELECT nombre_clase, sala, fecha, hora_inicio
            FROM ASISTE_A
            WHERE dni_miembro = :dni
        ");
        $stmt->execute(['dni' => $dni]);
        $reservas = $stmt->fetchAll(PDO::FETCH_ASSOC);

        echo json_encode([
            "ok" => true,
            "reservas" => $reservas
        ]);
    } catch (PDOException $e) {
        echo json_encode([
            "ok" => false,
            "mensaje" => "Error al consultar reservas: " . $e->getMessage()
        ]);
    }
    $conn = null;
    exit;
}

// POST: registrar reserva
if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

$dni = $_POST['dni'] ?? null;
$nombre_clase = $_POST['clase'] ?? null;
$sala = $_POST['sala'] ?? null;
$fecha = $_POST['fecha'] ?? null;
$hora_inicio = $_POST['hora_inicio'] ?? null;

if (!$dni || !$nombre_clase || !$sala || !$fecha || !$hora_inicio) {
    echo json_encode([
        "ok" => false,
        "mensaje" => "Faltan datos para reservar."
    ]);
    exit;
}

try {
    // Verificar si ya existe la reserva
    $q = $conn->prepare("
        SELECT 1 FROM ASISTE_A
        WHERE dni_miembro = :dni
        AND nombre_clase = :clase
        AND sala = :sala
        AND fecha = :fecha
        AND hora_inicio = :hora_inicio
    ");
    $q->execute([
        ":dni" => $dni,
        ":clase" => $nombre_clase,
        ":sala" => $sala,
        ":fecha" => $fecha,
        ":hora_inicio" => $hora_inicio
    ]);

    if ($q->fetch()) {
        echo json_encode([
            "ok" => true,
            "mensaje" => "La clase ya estaba reservada."
        ]);
        exit;
    }

    // Insertar nueva reserva
    $insert = $conn->prepare("
        INSERT INTO ASISTE_A (dni_miembro, nombre_clase, sala, fecha, hora_inicio, calificacion, comentarios)
        VALUES (:dni, :clase, :sala, :fecha, :hora_inicio, NULL, NULL)
    ");
    $insert->execute([
        ":dni" => $dni,
        ":clase" => $nombre_clase,
        ":sala" => $sala,
        ":fecha" => $fecha,
        ":hora_inicio" => $hora_inicio
    ]);

    echo json_encode([
        "ok" => true,
        "mensaje" => "Reserva confirmada."
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "ok" => false,
        "mensaje" => "Error al registrar la reserva: " . $e->getMessage()
    ]);
}

$conn = null;
