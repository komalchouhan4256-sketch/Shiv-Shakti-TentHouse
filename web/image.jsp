<%@page import="java.io.*"%>

<%
    String name = request.getParameter("name");

    if (name == null || !name.matches("[a-zA-Z0-9() _.-]+\\.[pP][nN][gG]")) {
        response.sendError(400);
        return;
    }

    File file = new File("D:/ShivShakti/Bills", name);

    if (file.exists() && file.isFile()) {

        response.setContentType("image/png");

        FileInputStream fis = new FileInputStream(file);
        OutputStream os = response.getOutputStream();

        byte[] buffer = new byte[4096];
        int bytesRead;

        while ((bytesRead = fis.read(buffer)) != -1) {
            os.write(buffer, 0, bytesRead);
        }

        fis.close();
        os.flush();

    } else {
        response.sendError(404);
    }
%>