<?php
header("Content-Type: application/json; charset=UTF-8");

try {
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    
if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

  $dni = $_POST["dni"] ?? null;

    $stmt = $conn->prepare("
        SELECT 
            dni,
            nombre,
            apellidos,
            telefono,
            turno,
            salario
        FROM EMPLEADO
        WHERE dni = ?
    ");
    $stmt->execute([$dni]);
    $empleado = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$empleado) {
        echo json_encode(["error" => "Empleado no encontrado."]);
        exit;
    }

    // Por defecto Mantenimiento
    $rol = "Mantenimiento";
    $detalle = "";

    // Si es Recepcionista
    $q1 = $conn->prepare("SELECT usuario_sistema FROM RECEPCIONISTA WHERE dni = ?");
    $q1->execute([$dni]);
    if ($r = $q1->fetch(PDO::FETCH_ASSOC)) {
        $rol = "Recepcionista";
        $detalle = $r["usuario_sistema"];
    } else {
        // Si es Entrenador
        $q2 = $conn->prepare("SELECT especialidad FROM ENTRENADOR WHERE dni = ?");
        $q2->execute([$dni]);
        if ($e = $q2->fetch(PDO::FETCH_ASSOC)) {
            $rol = "Entrenador";
            $detalle = $e["especialidad"];
        }
    }

    $empleado["rol"] = $rol;
    $empleado["detalle"] = $detalle;

    echo json_encode($empleado);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["error" => "Error al cargar empleado: " . $e->getMessage()]);
}

$conn = null;
