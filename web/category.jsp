<%@page import="java.io.File"%>
<%@page import="java.net.URLEncoder"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
            <link rel="stylesheet" href="abc.css"/>

    <title>Category Photos</title>
    <style>
        body {
            font-family: Arial;
            text-align: center;
            background: #f5f5f5;
        }
        .gallery {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }
        .photo {
            background: white;
            padding: 10px;
            border-radius: 10px;
            width: 280px;
        }
        .photo img {
            width: 100%;
            height: 220px;
            object-fit: contain;
            cursor: pointer;
        }
        #popup {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,.9);
            justify-content: center;
            align-items: center;
            z-index: 10;
        }
        #popup img {
            max-width: 95%;
            max-height: 90%;
        }
    </style>
</head>
<body>

<%
String folder = request.getParameter("folder");

String[] allowed = {
    "Entrance",
    "Bhagat ji and navratri",
    "Stage",
    "Halidi mahendi",
    "Others"
};

boolean valid = false;
for(String item : allowed) {
    if(item.equals(folder)) valid = true;
}

if(!valid) {
    response.sendError(400, "Invalid category");
    return;
}

File dir = new File("D:/ShivShakti/Catalog", folder);
File[] files = dir.listFiles();

%>

<h1>SHIV SHAKTI TENT HOUSE</h1>
<h2><%= folder %></h2>

<div class="gallery">
<%
boolean found = false;

if(files != null) {
    for(File f : files) {
        if(f.isFile() && f.getName().toLowerCase().matches(".*\\.(jpg|jpeg|png|webp)")) {
            found = true;
            String name = URLEncoder.encode(f.getName(), "UTF-8");
%>
    <div class="photo">
        <img src="catalogImage.jsp?folder=<%= URLEncoder.encode(folder, "UTF-8") %>&name=<%= name %>"
             onclick="openPhoto(this.src)">
        <p><%= f.getName() %></p>
    </div>
<%
        }
    }
}
if(!found) {
%>
    <h3>Is category mein abhi photos nahi hain.</h3>
<%
}
%>
</div>

<div id="popup" onclick="this.style.display='none'">
    <img id="bigPhoto">
</div>

<script>
function openPhoto(src) {
    document.getElementById("popup").style.display = "flex";
    document.getElementById("bigPhoto").src = src;
}
</script>

</body>
</html>