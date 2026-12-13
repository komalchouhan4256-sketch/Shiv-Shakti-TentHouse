<%@page import="java.sql.*"%>

<%
 try
       {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
           Statement st=con.createStatement();
           int x= st.executeUpdate("delete from records where Remaninig_amount= 0 ");
          if(x!=0)
          {
              response.sendRedirect("showall.jsp");
          }
          else
          {
              response.sendRedirect("showall.jsp");  
          }
          
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }
      
%>