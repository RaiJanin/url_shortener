<?php
    require '../utils/config.php';
    require '../utils/errhndl.php';

    header('Content-type: application/json');

    $ajaxDat = json_decode(file_get_contents("php://input"), true);

    $longUrl = $ajaxDat['lngrl'] ?? '';
    $Urlname = $ajaxDat['nmRl']?? '';
    $alias = $ajaxDat['cstlias']?? '';
    $expiry = (int)($ajaxDat['expy'] ?? 0);
    $defaultClick = 0;

    function generateRandomCode($length) {
        $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
        $randomStr = '';
        for ($i = 0; $i < $length; $i++) {
            $randomStr .= $characters[random_int(0, strlen($characters) - 1)];
        }
        return $randomStr;
    }

    if(!filter_var($longUrl, FILTER_VALIDATE_URL)) {
        echo json_encode(['success' => false , 'message' => 'Invalid Url']);
        return;
    }

    if($alias == null) {
        $shortCode = generateRandomCode(6);
    } else {
        $shortCode = $alias;
    }

    $check = $conn->prepare("SELECT short_code FROM url_codes WHERE short_code = ?");
    $check->bind_param("s", $shortCode);
    $check->execute();
    $checking = $check->get_result();

    if($checking->num_rows > 0) {
        if(isset($alias)) {
            echo json_encode(['success' => false, 'message' => 'Code already taken. Create a unique code and try again.']);
            return;
        }

        echo json_encode(['success' => false, 'message' => 'Code already taken. Press the shorten URL again to regenerate a unique code.']);
        return;
    }
    
    $shortUrl = $baseUrl.$shortCode;

    if($expiry == null) {
        $expiryDate = null;
    } else {
        $expiryDate = date('Y-m-d H:i:s', strtotime("+$expiry days"));
    }

    $insert = $conn->prepare("INSERT INTO url_codes (url_name, long_url, short_code, clicks, expires_at)
                                VALUES (?,?,?,?,?)");
    $insert->bind_param("sssis", $Urlname, $longUrl, $shortCode, $defaultClick, $expiryDate);
    
    if(!$insert->execute()) {
        http_response_code(500);
        echo json_encode([
            'success' => false,
            'message' => 'Error inserting data.',
            'error' => $insert->error
        ]);
        return;
    }

    echo json_encode([
        'success' => true,
        'generatedUrl' => $shortUrl,
        'longUrl' => $longUrl,
        'name' => $Urlname,
        'expiry' => $expiryDate
    ]);

    $conn->close();
?>