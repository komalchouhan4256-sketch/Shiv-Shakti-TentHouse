
<%@page import="java.sql.*"%>
<%@page import="java.io.*"%>
<%@page import="java.nio.file.*"%>
<%@page import="java.util.Base64"%>

<%
    String s1 =request.getParameter("billno");
             String s2 =request.getParameter("name");
             String s3 =request.getParameter("add");
             String s4 =request.getParameter("mobile");
             String s5 =request.getParameter("total");
             String s6 =request.getParameter("paid");
             String s7 =request.getParameter("remaining");

       try
       {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
           Statement st=con.createStatement();
          int x= st.executeUpdate("insert into records values('"+s1+"','"+s2+"','"+s3+"','"+s4+"','"+s5+"','"+s6+"','"+s7+"')");
             
             if(x!=0)
{
    String imageData = request.getParameter("billImage");

    if(imageData != null && imageData.startsWith("data:image/png;base64,")) {

        String base64 = imageData.substring(imageData.indexOf(",") + 1);

        byte[] imageBytes = Base64.getDecoder().decode(base64);

        File folder = new File("D:/ShivShakti/Bills");
        folder.mkdirs();

        FileOutputStream fos = new FileOutputStream(folder + "/Bill_" + s1 + ".png");

        fos.write(imageBytes);
        fos.close();
    }

    response.sendRedirect("showall.jsp");
    return;
     
          }
          else
          {
           out.print("<h>SORRY TRY AGAIN<h>");   
          }
          
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }
       %>