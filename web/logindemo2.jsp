<%@page import="java.sql.*"%>
<%
  String n1 =request.getParameter("n1");
       String n2 =request.getParameter("n2");

       try
       {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
           Statement st=con.createStatement();
           String q = "select * from regis where name='"+n1+"' AND pass='"+n2+"'";
           ResultSet rs = st.executeQuery(q);
           if (rs.next())
           {
             HttpSession Session = request.getSession();
               Session.setAttribute("un",n1);
             
               response.sendRedirect("onlymenu.jsp");
           }
           else 
           {
               response.sendRedirect("login.jsp?s1=INVALID USERNAME OR PASSWORD ");
               
           }
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }  
%>