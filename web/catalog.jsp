<%@page import="java.io.File"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
            <link rel="stylesheet" href="abc.css"/>

    <title>Shiv Shakti Catalog</title>
    <style>
        body {
            font-family: Arial;
            text-align: center;
            background: #f5f5f5;
        }
        h1 { color: #8b0000; }
        .category {
            display: inline-block;
            width: 220px;
            padding: 25px;
            margin: 15px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 8px #bbb;
            text-decoration: none;
            color: black;
            font-size: 20px;
        }
        .category:hover {
            background: #ffe4e1;
        }
    </style>
</head>
<body>

<h1>SHIV SHAKTI TENT HOUSE</h1>
<h2>PHOTO CATALOG</h2>

<a class="category" href="category.jsp?folder=Entrance">Entrance</a>

<a class="category" href="category.jsp?folder=Bhagat%20ji%20and%20navratri">
Bhagat Ji and Navratri</a>

<a class="category" href="category.jsp?folder=Stage">Stage</a>

<a class="category" href="category.jsp?folder=Halidi%20mahendi">
Haldi Mehendi</a>

<a class="category" href="category.jsp?folder=Others">Others</a>

</body>
</html>