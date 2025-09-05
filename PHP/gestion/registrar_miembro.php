<?php
header("Content-Type: text/plain; charset=UTF-8");
try {
    $conn = new PDO('mysql:host=localhost;dbname=gimnasio;charset=utf8', 'root', '');
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo "Conexión fallida: " . $e->getMessage();
    exit;
}

if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

$datos="";
if(isset($_POST)){
$datos = $_POST;
}
$referido = $datos['referido'] ?? null;

try {
    if ($referido) {
        $q = $conn->prepare("SELECT 1 FROM MIEMBRO WHERE dni = :referido");
        $q->execute([":referido" => $referido]);
        if (!$q->fetch()) {
            echo "El DNI del miembro que te ha referido no existe.";
            exit;
        }
    }

    $hoy = date("Y-m-d");

    $stmt1 = $conn->prepare("
        INSERT INTO MIEMBRO (dni, nombre, apellidos, fecha_nacimiento, telefono, direccion,
                            correo_electronico, fecha_alta, referido, estado, fecha_baja)
        VALUES (:dni, :nombre, :apellidos, :fecha_nacimiento, :telefono, :direccion, :correo, :fecha_alta, :referido, 'Activo', NULL)
    ");
    $stmt1->execute([
        ":dni" => $datos['dni'],
        ":nombre" => $datos['nombre'],
        ":apellidos" => $datos['apellidos'],
        ":fecha_nacimiento" => $datos['fecha_nacimiento'],
        ":telefono" => $datos['telefono'],
        ":direccion" => $datos['direccion'],
        ":correo" => $datos['correo'],
        ":fecha_alta" => $hoy,
        ":referido" => $referido
    ]);

    $stmt2 = $conn->prepare("
        INSERT INTO MEMBRESIA (dni_miembro, fecha_alta, modalidad, periodicidad)
        VALUES (:dni, :fecha_alta, :modalidad, :periodicidad)
    ");
    $stmt2->execute([
        ":dni" => $datos['dni'],
        ":fecha_alta" => $hoy,
        ":modalidad" => $datos['modalidad'],
        ":periodicidad" => $datos['periodicidad']
    ]);

    echo "Miembro registrado correctamente.";
} catch (PDOException $e) {
    echo "Error al registrar miembro: " . $e->getMessage();
}
    $conn = null;
