<%@page import="java.sql.*"%>
<%@include file="menu.jsp" %>
<%
             String s1 =request.getParameter("n1");
             String s2 =request.getParameter("n2");
             String s3 =request.getParameter("n3");
             String s4 =request.getParameter("n4");
             String s5 =request.getParameter("n5");
           
             int a=Integer.parseInt(s3);
             int b=Integer.parseInt(s4);
             int c=Integer.parseInt(s5);
             int k11=a+b;
             int k22=c-a;
             String k1=String.valueOf(k11);
             String k2=String.valueOf(k22);
             

       try
       {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
           Statement st=con.createStatement();
 int x= st.executeUpdate("update records set Paid_amount='"+k1+"',Remaninig_amount='"+k2+"'where Address='"+s2+"' AND Name='"+s1+"' ");
              if(x!=0)
          {
                       
                          response.sendRedirect("showall.jsp");

          }
          else
          {
                          out.println("<h>Data not update<h>");
              
          }
          
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }
       %>