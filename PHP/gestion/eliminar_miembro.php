<?php
try {
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo "Error de conexión: " . $e->getMessage();
    exit;
}

if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true) ;
}

$dni = $_POST["dni"] ?? null;

try {
    $stmt = $conn->prepare("DELETE FROM MIEMBRO WHERE dni = ?");
    $stmt->execute([$dni]);

    echo "Miembro eliminado correctamente.";
} catch (PDOException $e) {
    echo "Error al eliminar miembro: " . $e->getMessage();
} finally {
    $conn = null;
}
