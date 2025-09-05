<?php
header("Content-Type: application/json; charset=UTF-8");


try {
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);


    if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
    }

    $filtroDni = $_POST['filtroDni'] ?? '';
    $filtroNombre = $_POST['filtroNombre'] ?? '';
    $filtroApellidos = $_POST['filtroApellidos'] ?? '';

    $sql = "
        SELECT
            dni,
            nombre,
            apellidos,
            fecha_nacimiento,
            telefono,
            direccion,
            correo_electronico,
            fecha_alta,
            referido,
            estado,
            fecha_baja
        FROM MIEMBRO
        WHERE 1
    ";

    $params = [];

    if ($filtroDni !== '') {
        $sql .= " AND dni LIKE :dni";
        $params[':dni'] = "%$filtroDni%";
    }
    if ($filtroNombre !== '') {
        $sql .= " AND nombre LIKE :nombre";
        $params[':nombre'] = "%$filtroNombre%";
    }
    if ($filtroApellidos !== '') {
        $sql .= " AND apellidos LIKE :apellidos";
        $params[':apellidos'] = "%$filtroApellidos%";
    }

    $sql .= " ORDER BY apellidos, nombre";

    $stmt = $conn->prepare($sql);
    $stmt->execute($params);
    $miembros = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode([
        "ok" => true,
        "miembros" => $miembros
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "ok" => false,
        "mensaje" => "Error al cargar miembros: " . $e->getMessage()
    ]);
}

$conn = null;
