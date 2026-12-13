<%@page import="java.io.*"%>
<%@page contentType="image/jpeg"%>
<%
String folder = request.getParameter("folder");
String name = request.getParameter("name");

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

if(!valid || name == null || !name.matches("[a-zA-Z0-9_.-]+\\.(jpg|jpeg|png|webp)")) {
    response.sendError(400);
    return;
}

File file = new File("D:/ShivShakti/Catalog/" + folder, name);

if(file.exists() && file.isFile()) {
    String lower = name.toLowerCase();
    if(lower.endsWith(".png")) response.setContentType("image/png");
    else if(lower.endsWith(".webp")) response.setContentType("image/webp");
    else response.setContentType("image/jpeg");

    FileInputStream fis = new FileInputStream(file);
    OutputStream os = response.getOutputStream();

    byte[] buffer = new byte[4096];
    int bytesRead;

    while((bytesRead = fis.read(buffer)) != -1) {
        os.write(buffer, 0, bytesRead);
    }

    fis.close();
    os.flush();
} else {
    response.sendError(404);
}
%>