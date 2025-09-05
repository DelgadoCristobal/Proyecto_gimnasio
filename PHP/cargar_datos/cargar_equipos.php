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
}

$where = [];
$params = [];

// Filtros 
if (!empty($data['filtroNombre'])) {
    $where[] = "e.nombre LIKE :nombre";
    $params[':nombre'] = "%" . $data['filtroNombre'] . "%";
}

if (!empty($data['filtroSala'])) {
    $where[] = "e.nombre_sala LIKE :sala";
    $params[':sala'] = "%" . $data['filtroSala'] . "%";
}

if (!empty($data['filtroMarca'])) {
    $where[] = "e.marca LIKE :marca";
    $params[':marca'] = "%" . $data['filtroMarca'] . "%";
}

if (!empty($data['filtroEstado'])) {
    $where[] = "e.estado LIKE :estado";
    $params[':estado'] = "%" . $data['filtroEstado'] . "%";
}

if (!empty($data['filtroProveedor'])) {
    $where[] = "CONCAT(p.nombre, ' ', p.apellidos) LIKE :proveedor";
    $params[':proveedor'] = "%" . $data['filtroProveedor'] . "%";
}

// Filtro por fechas
if (!empty($data['fechaDesde']) && !empty($data['fechaHasta'])) {
    $where[] = "e.fecha BETWEEN :desde AND :hasta";
    $params[':desde'] = $data['fechaDesde'];
    $params[':hasta'] = $data['fechaHasta'];
} elseif (!empty($data['fechaDesde'])) {
    $where[] = "e.fecha >= :desde";
    $params[':desde'] = $data['fechaDesde'];
} elseif (!empty($data['fechaHasta'])) {
    $where[] = "e.fecha <= :hasta";
    $params[':hasta'] = $data['fechaHasta'];
}

$sql = "SELECT e.numero, e.nombre, e.nombre_sala, e.marca, e.estado, e.importe, e.fecha,
              CONCAT(p.nombre, ' ', p.apellidos) AS proveedor
        FROM EQUIPO e
        JOIN PROVEEDOR p ON e.dni_proveedor = p.dni";

if (count($where) > 0) {
    $sql .= " WHERE " . implode(" AND ", $where);
}

$sql .= " ORDER BY e.nombre, e.numero";

try {
    $stmt = $conn->prepare($sql);
    $stmt->execute($params);

    $equipos = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($equipos);

} catch (PDOException $e) {
    echo json_encode(["error" => "Error en la consulta: " . $e->getMessage()]);
}
$conn = null;
