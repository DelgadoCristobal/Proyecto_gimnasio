<?php
header("Content-Type: application/json; charset=UTF-8");


try {
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

      
if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

$dni = $_POST['dni'] ?? null;
$nombre = $_POST['nombre'] ?? null;
$apellidos = $_POST['apellidos'] ?? null;
$fecha_nacimiento = $_POST['fecha_nacimiento'] ?? null;
$telefono = $_POST['telefono'] ?? null;
$direccion = $_POST['direccion'] ?? null;
$correo = $_POST['correo'] ?? null;
$referido = $_POST['referido'] ?? null;
$fecha_alta = $_POST['fecha_alta'] ?? null;
$fecha_baja = $_POST['fecha_baja'] ?? null;
$estado = $_POST['estado'] ?? null;

if (!$dni) {
    echo json_encode([
        "ok" => false,
        "mensaje" => "DNI no proporcionado"
    ]);
    exit;
}

// Si pasa a inactivo y no hay fecha_baja, se pone hoy
if ($estado === "Inactivo" && !$fecha_baja ) {
    $fecha_baja = date("Y-m-d");
}

// Si pasa a activo, se limpia la fecha_baja
if ($estado === "Activo") {
    $fecha_baja = null;
}

    $sql = "
        UPDATE MIEMBRO SET
            nombre = ?,
            apellidos = ?,
            fecha_nacimiento = ?,
            telefono = ?,
            direccion = ?,
            correo_electronico = ?,
            referido = ?,
            fecha_alta = ?,
            fecha_baja = ?,
            estado = ?
        WHERE dni = ?
    ";

    $stmt = $conn->prepare($sql);
    $stmt->execute([
        $nombre,
        $apellidos,
        $fecha_nacimiento,
        $telefono,
        $direccion,
        $correo,
        $referido,
        $fecha_alta,
        $fecha_baja,
        $estado,
        $dni
    ]);

    echo json_encode([
        "ok" => true,
        "mensaje" => "El miembro se ha actualizado correctamente."
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "ok" => false,
        "mensaje" => "Error al actualizar miembro: " . $e->getMessage()
    ]);
}

$conn = null;
