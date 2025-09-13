<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>



<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Downloads - Sơn Tùng MTP</title>
    <link rel="stylesheet" href="styles/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #0f0f0f;
            color: #f1f1f1;
            text-align: center;
            padding: 40px;
        }
        h1 {
            margin-bottom: 30px;
            font-size: 28px;
            color: #4ade80;
        }
        table {
            margin: 0 auto;
            border-collapse: collapse;
            width: 70%;
            background: #1e1e1e;
            border-radius: 8px;
            overflow: hidden;
        }
        th, td {
            padding: 14px 16px;
            border-bottom: 1px solid #333;
        }
        th {
            background: #27272a;
            color: #93c5fd;
            text-transform: uppercase;
            font-size: 14px;
        }
        td a {
            color: #22c55e;
            text-decoration: none;
            font-weight: bold;
        }
        td a:hover {
            color: #86efac;
            text-decoration: underline;
        }
        tr:hover {
            background: #2a2a2a;
        }
    </style>
</head>
<body>
<h1>🎶 Album Sơn Tùng M-TP</h1>


<table border="1" cellpadding="8">
    <tr>
        <th>Bài hát</th>
        <th>Tải về</th>
    </tr>
    <tr>
        <td>Hãy Trao Cho Anh</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/hay_trao_cho_anh.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Muộn Rồi Mà Sao Còn</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/muon_roi_ma_sao_con.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Chúng Ta Của Tương Lai</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/chung_ta_cua_tuong_lai.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Đừng Làm Trái Tim Anh Đau</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/dung_lam_trai_tim_anh_dau.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Có Chắc Yêu Là Đây</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/co_chac_yeu_la_day.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Chúng Ta Của Hiện Tại</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/chung_ta_cua_hien_tai.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Making My Way</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/making_my_way.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>There's No One At All</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/theres_no_one_at_all.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Khuôn Mặt Đáng Thương</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/khuon_mat_dang_thuong.mp3">MP3</a></td>
    </tr>
    <tr>
        <td>Mashup Buông Đôi Tay Nhau Ra &amp; Khuôn Mặt Đáng Thương</td>
        <td><a href="${pageContext.request.contextPath}/musicStore/sound/sonTungMTP/mashup_buong_doi_tay_nhau.mp3">MP3</a></td>
    </tr>
</table>

</body>
</html>
