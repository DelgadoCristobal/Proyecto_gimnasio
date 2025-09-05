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

$email = $_POST['emailLogin'] ?? '';
$dni = $_POST['passwordLogin'] ?? '';

// Buscar en MIEMBRO
$sqlMiembro = "SELECT dni, correo_electronico FROM MIEMBRO WHERE correo_electronico = :email AND dni = :dni";
$q1 = $conn->prepare($sqlMiembro);
$q1->bindParam(':email', $email);
$q1->bindParam(':dni', $dni);
$q1->execute();

$miembro = $q1->fetch(PDO::FETCH_ASSOC);

if ($miembro) {

    echo json_encode([
        "success" => true,
        "dni" => $miembro['dni'],
        "correo" => $miembro['correo_electronico'],
        "rol" => "miembro"
    ]);
    exit;
}

// Buscar en RECEPCIONISTA 
$sqlAdmin = "SELECT dni, usuario_sistema FROM RECEPCIONISTA WHERE usuario_sistema = :email AND dni = :dni";
$q2 = $conn->prepare($sqlAdmin);
$q2->bindParam(':email', $email);
$q2->bindParam(':dni', $dni);
$q2->execute();

$admin = $q2->fetch(PDO::FETCH_ASSOC);

if ($admin) {
    echo json_encode([
        "success" => true,
        "dni" => $admin['dni'],
        "correo" => $admin['usuario_sistema'],
        "rol" => "admin"
    ]);
} else {

    echo json_encode([
        "success" => false,
        "mensaje" => "Correo o DNI incorrectos."
    ]);
}

$conn = null;
