<%@page import="java.io.File"%>
<%@page import="java.net.URLEncoder"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
            <link rel="stylesheet" href="abc.css"/>

    <title>All Bill Photos - Shiv Shakti Tent House</title>

    <style>
        body {
            font-family: Arial;
            background: #f2f2f2;
            padding: 20px;
            margin: 0;
        }

        h1 {
            text-align: center;
            color: #8e2455;
        }

        h2 {
            text-align: center;
        }

        .gallery {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }

        .photo {
            width: 400px;
            padding: 10px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px #aaa;
        }

        .photo img {
            width: 100%;
            height: auto;
            cursor: pointer;
        }

        .photo p {
            text-align: center;
            font-weight: bold;
        }

        /* FULL SCREEN IMAGE */

        #imagePopup {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.9);
            justify-content: center;
            align-items: center;
        }

        #imagePopup img {
            max-width: 95%;
            max-height: 90%;
            object-fit: contain;
        }

        #imagePopup span {
            position: absolute;
            top: 15px;
            right: 30px;
            color: white;
            font-size: 40px;
            cursor: pointer;
        }
    </style>
</head>

<body>

<h1>SHIV SHAKTI TENT HOUSE</h1>
<h2>ALL BILL PHOTOS</h2>

<div class="gallery">

<%
    File folder = new File("D:/ShivShakti/Bills");
    File[] files = folder.listFiles();

    boolean found = false;

    if (files != null) {

        for (File f : files) {

            if (f.isFile() &&
                f.getName().toLowerCase().endsWith(".png")) {

                found = true;

                String imageName =
                    URLEncoder.encode(f.getName(), "UTF-8");
%>

    <div class="photo">

        <img src="image.jsp?name=<%= imageName %>"
             alt="Bill Photo"
             onclick="openImage(this.src)">

        <p><%= f.getName() %></p>

    </div>

<%
            }
        }
    }

    if (!found) {
%>

    <h3>Abhi koi bill photo available nahi hai.</h3>

<%
    }
%>

</div>

<!-- FULL SCREEN IMAGE POPUP -->

<div id="imagePopup" onclick="closeImage()">

    <span>&times;</span>

    <img id="bigImage" alt="Full Bill">

</div>

<script>

function openImage(src) {

    document.getElementById("imagePopup").style.display = "flex";

    document.getElementById("bigImage").src = src;

}

function closeImage() {

    document.getElementById("imagePopup").style.display = "none";

}

</script>

</body>
</html>