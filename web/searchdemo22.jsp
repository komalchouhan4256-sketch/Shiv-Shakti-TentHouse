<%@page import="java.sql.*"%>
 <%@include file="menu.jsp" %>       
<% 
            String s1=request.getParameter("n1");
            String s2=request.getParameter("n2");
            boolean found=false;
            try{
            
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
                Statement st=con.createStatement();
                String q="select * from records where Name='"+s1+"' AND Address='"+s2+"'";
                ResultSet rs=st.executeQuery(q);
                 if(rs.next())
                {
                  %>
                <center>
                <table cellpadding=20px">
               <td><h3>BILL_NO</h3></td>
                <td><h3>komal</h3></td>
             <td><h3>ADDERESS</h3></td>        
               <td><h3>MOBILE_NO</h3></td>
                <td><h3>TOTAL AMOUNT</h3></td>
                <td><h3>PAID AMOUNT</h3></td>
                <td><h3>REMANINIG AMOUNT</h3></td>
               
                      <%  
                 do{   
                    %>
                      <tr>                                           
                      <td><%=rs.getString(1)%></td>
                      <td><%=rs.getString(2)%></td>
                      <td><%=rs.getString(3)%></td>
                      <td><%=rs.getString(4)%></td>
                      <td><%=rs.getString(5)%></td>
                     <td><%=rs.getString(6)%></td>
                      <td><%=rs.getString(7)%></td>
                      </tr>
                      <%
                      }
                      while(rs.next());
                  %>
                              
                
                  <%
                      }
                else
                {
                out.print("<h>NO RECORD FOUND</h>");
                }
                
                con.close();
                
                 }
                catch(Exception e)
                {
                  out.println(e);
                }
                %>
                 </table>

                    </center>
                </div>
  </body>
  </html>
