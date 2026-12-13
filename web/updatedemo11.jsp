

<%@page import="java.sql.*"%>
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
 int x= st.executeUpdate("update records set Bill_no ='"+s1+"', Mobile_no='"+s4+"',Total_amount='"+s5+"',Paid_amount='"+s6+"',Remaninig_amount='"+s7+"' where Name='"+s2+"' AND Address='"+s3+"' ");
         
 //int x= st.executeUpdate("update insmarks set uname='"+s2+"',uphy='"+s3+"',uche='"+s4+"',umarks='"+s5+"'where uro='"+s1+"' ");   
 
 
         if(x!=0)
          {
                      
                          response.sendRedirect("showall.jsp");

          }
          else
          {
                          out.println("<h>Data not update</h>");
              
          }
          
           con.close();
       }
       catch(Exception e)
       {
           out.println(e);
           out.close();
       }
       
%>