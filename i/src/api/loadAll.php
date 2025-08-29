<?php
require '../utils/config.php';
require '../utils/errhndl.php';

header('Content-type: application/json');

$delete = $conn->query("DELETE FROM url_codes WHERE expires_at IS NOT NULL AND expires_at < NOW()");

$page = isset($_POST['page']) ? (int)$_POST['page'] : 1;
$limit = 6;
$offset = ($page - 1) * $limit;

$search = isset($_POST['search']) ? trim($_POST['search']) : '';
$sort = isset($_POST['sort']) ? $_POST['sort'] : 'newest';

$where = '';

if($search !== '') {
    $filterSearch = $conn->real_escape_string($search);
    $where = "WHERE url_name LIKE '%$filterSearch%' OR long_url LIKE '%$filterSearch&'";
}

switch($sort) {
    case 'oldest':
        $orderBy = "ORDER BY created_at ASC";
        break;
    case 'clicks':
        $orderBy = "ORDER BY clicks DESC";
        break;
    default:
        $orderBy = "ORDER BY created_at DESC";
        break;
}

$totalQuery = $conn->query("SELECT COUNT(*) as total FROM url_codes");
$total = $totalQuery->fetch_assoc()['total'];
$totalPages = ceil($total / $limit);

$loadUrls = $conn->query("SELECT * FROM url_codes $where $orderBy LIMIT $limit OFFSET $offset");

if (!$loadUrls) {
    echo json_encode([
        'has_data' => false,
        'message' => 'Something went wrong loading the data',
        'error' => $conn->error
    ]);
    exit;
}

if ($loadUrls->num_rows > 0) {
    $urls = [];
    while ($row = $loadUrls->fetch_assoc()) {
        $expiry = $row['expires_at'] ?? null;

        $expireWarn = false;
        if(!$expiry == null) {
            $now = new DateTime();
            $dateLimit = (clone $now)->modify('+3 days');
            $expires_at = new DateTime($expiry);

            if($expires_at >= $now && $expires_at <= $dateLimit) {
                $expireWarn = true;
            }
        }

        $urls[] = [
            'id' => $row['id'],
            'url_name' => $row['url_name'],
            'long_url' => $row['long_url'],
            'short_url' => $baseUrl . $row['short_code'],
            'clicks' => $row['clicks'],
            'created_at' => $row['created_at'],
            'expires_at' => $expiry,
            'expire_warning' => $expireWarn
        ];
    }

    $loadClicks = $conn->query("SELECT SUM(clicks) as total_clicks FROM url_codes");
    $totalClicks = $loadClicks->fetch_assoc()['total_clicks'] ?? 0;

    $todayLoad = $conn->query("SELECT COUNT(*) AS today_clicks FROM url_clicks WHERE DATE(clicked_at) = CURDATE()");
    $todayClicks = $todayLoad->fetch_assoc()['today_clicks'] ?? 0;

    $expiryquery = $conn->query("SELECT COUNT(*) as expiring_soon FROM url_codes WHERE expires_at IS NOT NULL AND expires_at < DATE_ADD(NOW(), INTERVAL 3 DAY)");
    $expiringSoon = $expiryquery->fetch_assoc()['expiring_soon'] ?? 0;

    echo json_encode([
        'has_data' => true,
        'page' => $page,
        'total' => $total,
        'totalPages' => $totalPages,
        'perPage' => $limit,
        'data' => $urls,
        'stats' => [
            'total_urls' => $total,
            'total_clicks' => $totalClicks,
            'clicks_today' => $todayClicks,
            'expiring_soon' => $expiringSoon
        ]
    ]);

} else {
    echo json_encode([
        'has_data' => false,
        'message' => 'No URLs found.',
        'data' => []
    ]);
}

