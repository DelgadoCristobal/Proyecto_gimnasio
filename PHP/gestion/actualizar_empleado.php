<?php
header("Content-Type: application/json; charset=UTF-8");

try {
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode(["ok" => false, "mensaje" => "Error de conexión: " . $e->getMessage()]);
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
$usuario_sistema = trim($_POST["usuario_sistema"] ?? "");
$especialidad = trim($_POST["especialidad"] ?? "");

if (!$dni) {
    echo json_encode(["ok" => false, "mensaje" => "DNI no proporcionado."]);
    exit;
}

try {
    $stmt = $conn->prepare("
        UPDATE EMPLEADO 
        SET nombre = ?, apellidos = ?, telefono = ?, turno = ?, salario = ?
        WHERE dni = ?
    ");
    $stmt->execute([$nombre, $apellidos, $telefono, $turno, $salario, $dni]);

    // Eliminar registros antiguos de rol
    $conn->prepare("DELETE FROM RECEPCIONISTA WHERE dni = ?")->execute([$dni]);
    $conn->prepare("DELETE FROM ENTRENADOR WHERE dni = ?")->execute([$dni]);
    $conn->prepare("DELETE FROM MANTENIMIENTO WHERE dni = ?")->execute([$dni]);

    // Insertar el nuevo rol
    switch ($rol) {
        case "Recepcionista":
            $stmt = $conn->prepare("INSERT INTO RECEPCIONISTA (dni, usuario_sistema) VALUES (?, ?)");
            $stmt->execute([$dni, $usuario_sistema]);
            break;
        case "Entrenador":
            $stmt = $conn->prepare("INSERT INTO ENTRENADOR (dni, especialidad) VALUES (?, ?)");
            $stmt->execute([$dni, $especialidad]);
            break;
        case "Mantenimiento":
            $stmt = $conn->prepare("INSERT INTO MANTENIMIENTO (dni) VALUES (?)");
            $stmt->execute([$dni]);
            break;
        default:
            throw new Exception("Rol no válido.");
    }

    echo json_encode(["ok" => true, "mensaje" => "Empleado actualizado correctamente."]);

} catch (Exception $e) {
    echo json_encode(["ok" => false, "mensaje" => "Error al actualizar empleado: " . $e->getMessage()]);
}

$conn = null;
