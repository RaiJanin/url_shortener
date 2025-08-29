<?php
    require '../utils/config.php';
    require '../utils/errhndl.php';

    header('Content-type: application/json');

    $delete = $conn->query("DELETE FROM url_codes WHERE expires_at IS NOT NULL AND expires_at < NOW()");

    $page = isset($_POST['page']) ? (int)$_POST['page'] : 1;
    $limit = 8;
    $offset = ($page - 1) * $limit;

    $totalQuery = $conn->query("SELECT COUNT(*) as total FROM url_codes");
    $total = $totalQuery->fetch_assoc()['total'];
    $totalPages = ceil($total / $limit);

    $savedUrls = $conn->query("SELECT * FROM url_codes ORDER BY id DESC LIMIT $limit OFFSET $offset");

    if($conn->error) {
        echo json_encode([
            'has_data' => false, 
            'message' => 'Something wrong loading the data',
            'error' => $conn->error
        ]);
        exit;
    }

    if($savedUrls->num_rows > 0) {
        $url =[];
        while($row = $savedUrls->fetch_assoc())
        {
            $url [] = [
                'id' => $row['id'],
                'url_name' => $row['url_name'],
                'long_url' => $row['long_url'],
                'short_url' => $baseUrl.$row['short_code'],
            ];
        }

        echo json_encode([
            "has_data" => true,
            "page" => $page,
            "total" => $total,
            "totalPages" => $totalPages,
            "perPage" => $limit,
            "message" => count($url) ? "URLs loaded" : "No URLs Found",
            "data" => $url
        ]);

    } else {
        echo json_encode([
            'has_data' => false, 
            'message' => 'No urls found.',
            'data' => []
        ]);
    }
?>