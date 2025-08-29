<?php

require '../utils/config.php';
require '../utils/errhndl.php';
require '../utils/identifiers.php';

header('Content-type: application/json');
$catch = json_decode(file_get_contents("php://input"), true);

if(isset($catch['urlId'])) {
    $Id = $catch['urlId'];

    if($Id == 0) {
        echo json_encode([
            'success' => false,
            'message' => 'Invalid Url'
        ]);
        exit;
    }

    $geturl = $conn->prepare("SELECT url_name, long_url, short_code, clicks, created_at, expires_at FROM url_codes WHERE id = ?");
    $geturl->bind_param("i", $Id);
    $geturl->execute();
    $getres = $geturl->get_result();

    $linkDetails = [];
    while($UrlDe = $getres->fetch_assoc()) {
        $linkDetails = [
            'short_url' => $baseUrl . $UrlDe['short_code'],
            'long_url' => $UrlDe['long_url'],
            'web_name' => $UrlDe['url_name'],
            'clicks' => $UrlDe['clicks'],
            'created_at' => $UrlDe['created_at'],
            'expiry_date' => $UrlDe['expires_at'] 
        ];
    }

    $idQuery = $conn->prepare("SELECT * FROM url_clicks WHERE url_id = ?");
    $idQuery->bind_param("i", $Id);
    $idQuery->execute();
    $getId = $idQuery->get_result();

    if($getId->num_rows == 0) {
        echo json_encode([
            'success' => true,
            'has_click_logs' => false,
            'message' => 'No Click Logs',
            'url_id' => $Id,
            'link_details' => $linkDetails
        ]);
        exit;
    }

    $linkData = [];
    while($store = $getId->fetch_assoc()) {

        $user_agent = parseUserAgent($store['user_agent']);
        $referrer = parseReferrer($store['referrer']);
        $location = getLocation($store['ip_address']);

        $linkData [] = [
            'clicked_at' => $location,
            'device' => $user_agent['device'],
            'device_type' => $user_agent['os'],
            'source' => $user_agent['browser'],
            'referrer' => $referrer
        ];
    }

    $clicksQuery = $conn->prepare("SELECT COUNT(*) AS total_clicks FROM url_clicks WHERE url_id = ? GROUP BY url_id");
    $clicksQuery->bind_param("i", $Id);
    $clicksQuery->execute();
    $clickResult = $clicksQuery->get_result();
    $totalClicks = $clickResult->fetch_assoc()['total_clicks'];

    $dailyQuery = $conn->prepare("SELECT DATE(clicked_at) AS click_date, COUNT(*) AS day_total FROM url_clicks WHERE url_id = ? GROUP BY click_date ORDER BY click_date DESC");
    $dailyQuery->bind_param("i", $Id);
    $dailyQuery->execute();
    $daily = $dailyQuery->get_result();

    $dailyClicks = [];
    while($dClck = $daily->fetch_assoc()) {
        $dailyClicks[] = $dClck;
    }

    echo json_encode([
        'success' => true,
        'has_click_logs' => true,
        'url_id' => $Id,
        'link_details' => $linkDetails,
        'link_data' => $linkData,
        'total_clicks' => $totalClicks,
        'daily_clicks' => $dailyClicks
    ]);

}