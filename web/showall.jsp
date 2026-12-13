<%@page import="java.sql.*"%>
 <html>
    <head>
        <link rel="stylesheet" href="abc.css"/>
    </head>
    <body>

<div id="mymenu">
        <ul>
                   <li>Home</li>
                   <li><a href="bill.jsp">New Bill</a></li>
                     <li><a href="payment.jsp">Payment</a></li>
                   <li><a href="insertdemo.jsp">Insert</a></li>
                   <li><a href="searchdemo1.jsp">Search Village</a></li>
                   <li><a href="searchdemo2.jsp">Search Name</a></li>
                   <li><a href="refresh.jsp">Showall</a></li>
                   <li><a href="updatedemo.jsp">Update</a></li>
                   <li><a href="deletedemo.jsp">Delete</a></li>
                   <li><a href="login.jsp">Logout</a></li>
                   <li>About</li>
                   <li>contact</li>
              
        </ul>
    </div>  
<div id='mydata'>
     <%      
     try{
            
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
                Statement st=con.createStatement();
                String q="select * from records";
                ResultSet rs=st.executeQuery(q);
                if(rs.next())
                {
                  %>
                <center>
                <table cellpadding=20px">
               <td><h3>BILL_NO</h3></td>
                <td><h3>NAME</h3></td>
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