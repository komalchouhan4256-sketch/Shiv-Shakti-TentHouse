          
<%@page import="java.sql.*"%>
<%@include file="menu.jsp" %>
            <% 
            String s1 =request.getParameter("n1");
             String s2 =request.getParameter("n2");
             String s3 =request.getParameter("n3");
             String s4 =request.getParameter("n4");
             String s5 =request.getParameter("n5");
             String s6 =request.getParameter("n6");
             String s7 =request.getParameter("n7");

       try
       {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
           Statement st=con.createStatement();
          int x= st.executeUpdate("insert into records values('"+s1+"','"+s2+"','"+s3+"','"+s4+"','"+s5+"','"+s6+"','"+s7+"')");
          if(x!=0)
          {
                          
                          response.sendRedirect("showall.jsp");

          }
          else
          {
            out.print("<h>Data not insert<h>");
          }
          
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }
       %>