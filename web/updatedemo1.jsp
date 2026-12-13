          
<%@page import="java.sql.*"%>
 <%@include file="menu.jsp" %>       

<%
            String s1=request.getParameter("n1");
             String s2=request.getParameter("n2");

            try{
            
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
                Statement st=con.createStatement();
                String q="select * from records where Name = '"+s1+"' AND Address='"+s2+"' ";
                ResultSet rs=st.executeQuery(q);
                
             
                if(rs.next())
                {
            %>
            <center>
             <form action="updatedemo11.jsp">
                    <table cellpadding="20px">
                        
                        <tr>
                            <td>Enter Billno</td>
                            <td><input type="text" value="<%=rs.getString(1)%>" name="n1"></td>
                        </tr><tr>
                            <td>Enter Name</td>
                            <td><input type="text" value="<%=rs.getString(2)%>" name="n2"></td>
                        </tr>
                        <tr>
                            <td>Enter village</td>
                            <td><input type="text" value="<%=rs.getString(3)%>" name="n3"></td>
                        </tr>
                        <tr>
                            <td>Enter Cnn</td>
                            <td><input type="text" value="<%=rs.getString(4)%>" name="n4" ></td>
                        </tr>
                        <tr>
                            <td>Enter TotalAmount</td>
                            <td><input type="text" value="<%=rs.getString(5)%>" name="n5" ></td>
                        </tr>
                        <tr>
                            <td>Enter Paid Amount</td>
                            <td><input type="text" value="<%=rs.getString(6)%>" name="n6" ></td>
                        </tr>
                            <td>Enter Due Amount</td>
                            <td><input type="text" value="<%=rs.getString(7)%>" name="n7"></td>
                        </tr>


                        <tr>
                            <th colspan="2"> <input type="submit" value="Insert Data" class="B"></th>
                        </tr>
                  <%       }
                else
                {
                     out.print("<h>Invalid Name or village</h>");
                }
                  
                 
                    con.close();
                 }
                catch(Exception e)
                {
                  out.println(e);
                }
                %>
                        </table>
                </form>
            </center>
            
                </div>
               </body>
                </html>
