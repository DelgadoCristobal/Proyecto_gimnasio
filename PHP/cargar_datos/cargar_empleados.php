<?php
header("Content-Type: application/json; charset=UTF-8");

if (count($_POST) === 0) {
    $_POST = json_decode(file_get_contents("php://input"), true);
}

// Filtros
$filtro = $_POST['filtro'] ?? '';
$filtroTurno = $_POST['filtroTurno'] ?? '';
$salarioMin = $_POST['salarioMin'] ?? '';
$salarioMax = $_POST['salarioMax'] ?? '';
$filtroRol = $_POST['filtroRol'] ?? '';

try {

  
    $conn = new PDO("mysql:host=localhost;dbname=gimnasio;charset=utf8", "root", "");
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $sql = "
        SELECT 
            EMPLEADO.dni,
            EMPLEADO.nombre,
            EMPLEADO.apellidos,
            EMPLEADO.telefono,
            EMPLEADO.turno,
            EMPLEADO.salario,
            CASE
                WHEN RECEPCIONISTA.dni IS NOT NULL THEN 'Recepcionista'
                WHEN ENTRENADOR.dni IS NOT NULL THEN 'Entrenador'
                WHEN MANTENIMIENTO.dni IS NOT NULL THEN 'Mantenimiento'
                ELSE 'Otro'
            END AS rol,
            CASE
                WHEN RECEPCIONISTA.dni IS NOT NULL THEN RECEPCIONISTA.usuario_sistema
                WHEN ENTRENADOR.dni IS NOT NULL THEN ENTRENADOR.especialidad
                ELSE NULL
            END AS detalle
        FROM EMPLEADO
        LEFT JOIN RECEPCIONISTA ON EMPLEADO.dni = RECEPCIONISTA.dni
        LEFT JOIN ENTRENADOR ON EMPLEADO.dni = ENTRENADOR.dni
        LEFT JOIN MANTENIMIENTO ON EMPLEADO.dni = MANTENIMIENTO.dni
        WHERE 1
    ";

    $params = [];

    if ($filtro !== '') {
        $sql .= " AND (
            EMPLEADO.nombre LIKE :filtro OR
            EMPLEADO.apellidos LIKE :filtro OR
            EMPLEADO.dni LIKE :filtro
        )";
        $params[":filtro"] = "%$filtro%";
    }

    if ($filtroTurno !== '') {
        $sql .= " AND EMPLEADO.turno = :turno";
        $params[":turno"] = $filtroTurno;
    }

    if ($salarioMin !== '') {
        $sql .= " AND EMPLEADO.salario >= :salarioMin";
        $params[":salarioMin"] = $salarioMin;
    }

    if ($salarioMax !== '') {
        $sql .= " AND EMPLEADO.salario <= :salarioMax";
        $params[":salarioMax"] = $salarioMax;
    }

    if ($filtroRol !== '') {
        $sql .= " AND (
            (:rol = 'Recepcionista' AND RECEPCIONISTA.dni IS NOT NULL) OR
            (:rol = 'Entrenador' AND ENTRENADOR.dni IS NOT NULL) OR
            (:rol = 'Mantenimiento' AND MANTENIMIENTO.dni IS NOT NULL)
        )";
        $params[":rol"] = $filtroRol;
    }

    $sql .= " ORDER BY EMPLEADO.apellidos, EMPLEADO.nombre";

    $stmt = $conn->prepare($sql);
    $stmt->execute($params);
    $empleados = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode($empleados);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["error" => "Error al cargar empleados: " . $e->getMessage()]);
}

$conn = null;
