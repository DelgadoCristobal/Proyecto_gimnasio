<?php
header("Content-Type: application/json");

try {
    $conn = new PDO('mysql:host=localhost;dbname=gimnasio;charset=utf8', 'root', '');
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode(["error" => "Conexión fallida: " . $e->getMessage()]);
    exit;
}

if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
    
}$dni = $data["dni"] ?? null;

if (!$dni) {
    echo json_encode(["error" => "DNI no proporcionado"]);
    exit;
}

try {
     $stmt = $conn->prepare("SELECT * FROM MIEMBRO WHERE dni = ?");
    $stmt->execute([$dni]);
    $miembro = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($miembro) {
        $response = $miembro;
    } else {
        $response = ["error" => "Miembro no encontrado."];
    }

    echo json_encode($response);

} catch (PDOException $e) {
    echo json_encode(["error" => "Error en la consulta: " . $e->getMessage()]);
    exit;
}

$conn = null;