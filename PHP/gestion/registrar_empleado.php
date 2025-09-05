<?php
try {
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo "Error de conexión: " . $e->getMessage();
    exit;
}

if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

$dni = trim($_POST["dni"] ?? "");
$nombre = trim($_POST["nombre"] ?? "");
$apellidos = trim($_POST["apellidos"] ?? "");
$telefono = trim($_POST["telefono"] ?? "");
$turno = trim($_POST["turno"] ?? "");
$salario = trim($_POST["salario"] ?? "");
$rol = trim($_POST["rol"] ?? "");

try {
    $stmt = $conn->prepare("
        INSERT INTO EMPLEADO (dni, nombre, apellidos, telefono, turno, salario) 
        VALUES (?, ?, ?, ?, ?, ?)
    ");
    $stmt->execute([$dni, $nombre, $apellidos, $telefono, $turno, $salario]);

    if ($rol === "Recepcionista" && isset($_POST["usuario_sistema"])) {
        $usuario = trim($_POST["usuario_sistema"]);
        $stmt = $conn->prepare("INSERT INTO RECEPCIONISTA (dni, usuario_sistema) VALUES (?, ?)");
        $stmt->execute([$dni, $usuario]);
    } elseif ($rol === "Entrenador" && isset($_POST["especialidad"])) {
        $especialidad = trim($_POST["especialidad"]);
        $stmt = $conn->prepare("INSERT INTO ENTRENADOR (dni, especialidad) VALUES (?, ?)");
        $stmt->execute([$dni, $especialidad]);
    } elseif ($rol === "Mantenimiento") {
        $stmt = $conn->prepare("INSERT INTO MANTENIMIENTO (dni) VALUES (?)");
        $stmt->execute([$dni]);
    }

    echo "Empleado registrado correctamente.";
} catch (PDOException $e) {
    echo "Error al registrar empleado: " . $e->getMessage();
}
    $conn = null;
