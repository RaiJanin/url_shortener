<?php

    $codeU = "";
    if(!empty($_GET)) {
        include 'src/utils/config.php';

        foreach($_GET as $key=>$val) {
            $e = mysqli_real_escape_string($conn, $key);
            $codeU = str_replace('/', '', $e);
        }

        $matchURL = $conn->prepare("SELECT id, long_url FROM url_codes WHERE short_code = ?");
        $matchURL->bind_param("s", $codeU);
        $matchURL->execute();
        $getURL = $matchURL->get_result();

        if($getURL->num_rows > 0) {
            if ($row = $getURL->fetch_assoc()) {
                $redirect = $row['long_url'];
                $urlId = $row['id'];

                $ip = $_SERVER['REMOTE_ADDR'] ?? null;
                $userAgent = $_SERVER['HTTP_USER_AGENT'] ?? null;
                $referrer = $_SERVER['HTTP_REFERER'] ?? "Direct";

                $logStmt = $conn->prepare("INSERT INTO url_clicks (url_id, ip_address, user_agent, referrer) VALUES (?, ?, ?, ?)");
                $logStmt->bind_param("isss", $urlId, $ip, $userAgent, $referrer);

                if(!$logStmt->execute()) {
                    echo json_encode(['success' => false, 'message' => 'Error logging click']);
                }

                $updateclick = $conn->prepare("UPDATE url_codes SET clicks = clicks+1 WHERE short_code = ?");
                $updateclick->bind_param("s", $codeU);

                if(!$updateclick->execute()) {
                    echo json_encode(['success' => false, 'message' => 'Error storing click count']);
                }

                $updateclick->close();

                header("Location: ".$redirect);
                exit;
            }    
        } 
        else {
            header("Location: /i/error/");
            exit;
        }
    } 
    
    header("Location: home/");
?>

