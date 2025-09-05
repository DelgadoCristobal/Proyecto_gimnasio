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

try {
    $anio = (int)($_POST['anio'] ?? 0);
    $mes  = (int)($_POST['mes']  ?? 0);

    // Calcular último día del mes (t)
    $ultimo_dia_mes = date("Y-m-t", strtotime("$anio-$mes-01"));

    // Altas y bajas en el mes seleccionado
    $stmt = $conn->prepare("
        SELECT 
            (SELECT COUNT(*) FROM MIEMBRO WHERE YEAR(fecha_alta)=:anio AND MONTH(fecha_alta)=:mes) AS num_altas,
            (SELECT COUNT(*) FROM MIEMBRO WHERE YEAR(fecha_baja)=:anio AND MONTH(fecha_baja)=:mes) AS num_bajas
    ");
    $stmt->execute(['anio'=>$anio, 'mes'=>$mes]);
    $miembro = $stmt->fetch(PDO::FETCH_ASSOC);

    // Total miembros activos hasta el último día del mes
    $stmt = $conn->prepare("
        SELECT COUNT(*) AS total_activos
        FROM MIEMBRO
        WHERE fecha_alta <= :ultimo_dia_mes
          AND (fecha_baja IS NULL OR fecha_baja > :ultimo_dia_mes)
    ");
    $stmt->execute(['ultimo_dia_mes' => $ultimo_dia_mes]);
    $total_activos = (int)$stmt->fetchColumn();

    // Pagos e ingresos totales
    $stmt = $conn->prepare("
        SELECT 
            COUNT(*) AS num_pagos,
            COALESCE(SUM(monto),0) AS total_ingresos
        FROM PAGO
        WHERE YEAR(fecha)=:anio AND MONTH(fecha)=:mes
    ");
    $stmt->execute(['anio'=>$anio, 'mes'=>$mes]);
    $pagos = $stmt->fetch(PDO::FETCH_ASSOC);

    // Ingresos por método de pago
    $stmt = $conn->prepare("
        SELECT metodo_pago, COALESCE(SUM(monto),0) AS ingresos
        FROM PAGO
        WHERE YEAR(fecha)=:anio AND MONTH(fecha)=:mes
        GROUP BY metodo_pago
    ");
    $stmt->execute(['anio'=>$anio, 'mes'=>$mes]);
    $ingresos_metodo = $stmt->fetchAll(PDO::FETCH_KEY_PAIR);

    // Membresías nuevas por modalidad y periodicidad
    $stmt = $conn->prepare("
        SELECT modalidad, periodicidad, COUNT(*) AS cantidad
        FROM MEMBRESIA
        WHERE YEAR(fecha_alta)=:anio AND MONTH(fecha_alta)=:mes
        GROUP BY modalidad, periodicidad
        ORDER BY modalidad, periodicidad
    ");
    $stmt->execute(['anio'=>$anio, 'mes'=>$mes]);
    $membresias_raw = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $membresias = [];
    $total_membresias = 0;
    foreach ($membresias_raw as $row) {
        $mod = $row['modalidad'];
        $per = $row['periodicidad'];
        $cant = (int)$row['cantidad'];

        if (!isset($membresias[$mod])) {
            $membresias[$mod] = [];
        }
        $membresias[$mod][$per] = $cant;
        $total_membresias += $cant;
    }

    // Máquinas por tipo hasta el último día del mes
    $stmt = $conn->prepare("
        SELECT MAQUINA.tipo_maquina, COUNT(*) AS cantidad
        FROM MAQUINA
        JOIN EQUIPO ON MAQUINA.nombre = EQUIPO.nombre and MAQUINA.numero =EQUIPO.numero
        WHERE EQUIPO.fecha <= :ultimo_dia_mes
        GROUP BY MAQUINA.tipo_maquina
    ");
    $stmt->execute(['ultimo_dia_mes' => $ultimo_dia_mes]);
    $maquinas = $stmt->fetchAll(PDO::FETCH_KEY_PAIR);

    // Pesos libres hasta el último día del mes
$stmt = $conn->prepare("
    SELECT PESO_LIBRE.nombre, COUNT(*) AS cantidad
    FROM PESO_LIBRE
    JOIN EQUIPO ON PESO_LIBRE.nombre = EQUIPO.nombre AND PESO_LIBRE.numero = EQUIPO.numero
    WHERE EQUIPO.fecha <= :ultimo_dia_mes
    GROUP BY PESO_LIBRE.nombre
    ORDER BY PESO_LIBRE.nombre
");

$stmt->execute(['ultimo_dia_mes' => $ultimo_dia_mes]);
$pesos_libres = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $response = [
        'periodo' => sprintf('%04d-%02d', $anio, $mes),
        'miembro' => [
            'altas' => (int)$miembro['num_altas'],
            'bajas' => (int)$miembro['num_bajas'],
            'activos_totales' => $total_activos
        ],
        'pagos' => [
            'cantidad'       => (int)$pagos['num_pagos'],
            'total_ingresos' => round((float)$pagos['total_ingresos'], 2),
            'por_metodo'     => array_map('floatval', $ingresos_metodo),
        ],
        'membresia' => [
            'total_nuevas' => $total_membresias,
            'detalle'      => $membresias
        ],
        'maquinas' => $maquinas,
        'pesos_libres' => $pesos_libres
    ];

    echo json_encode($response);

} catch (PDOException $e) {
    echo json_encode(['error' => $e->getMessage()]);
}
    $conn = null;
