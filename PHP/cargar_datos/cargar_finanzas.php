<?php
header("Content-Type: application/json");

try {
    $conn = new PDO('mysql:host=localhost;dbname=gimnasio;charset=utf8', 'root', '');
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "mensaje" => "Conexión fallida: " . $e->getMessage()
    ]);
    exit;
}
if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

$dni = "";
if (!empty($_GET["dni"])) {
    $dni = $_GET["dni"];
} elseif (!empty($_POST["dni"])) {
    $dni = $_POST["dni"];
}

if (empty($dni)) {
    echo json_encode([
        "success" => false,
        "mensaje" => "DNI no proporcionado"
    ]);
    exit;
}

try {
    $stmt1 = $conn->prepare("
        SELECT fecha_alta, modalidad, periodicidad
        FROM MEMBRESIA
        WHERE dni_miembro = ?
        ORDER BY fecha_alta DESC
    ");
    $stmt1->execute([$dni]);
    $membresias = $stmt1->fetchAll(PDO::FETCH_ASSOC);

    $stmt2 = $conn->prepare("
        SELECT fecha, monto, metodo_pago
        FROM PAGO
        WHERE dni_miembro = ?
        ORDER BY fecha DESC
    ");
    $stmt2->execute([$dni]);
    $pagos = $stmt2->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode([
        "success" => true,
        "membresias" => $membresias,
        "pagos" => $pagos
    ]);
} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "mensaje" => "Error en la consulta: " . $e->getMessage()
    ]);
    exit;
}

$conn = null;
