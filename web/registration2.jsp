<%@page import="java.sql.*"%>

<%
String s1 =request.getParameter("u1");
       String s2 =request.getParameter("u2");
       String s3 =request.getParameter("u3");

       try
       {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
           Statement st=con.createStatement();
          int x= st.executeUpdate("insert into regis values('"+s1+"','"+s2+"','"+s3+"')");
          if(x!=0)
          {
              out.println("Data inserted");
              response.sendRedirect("login.jsp");
          }
          else
          {
              out.println("<h>Data Not Insert<h>");
          }
          
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }
      %>