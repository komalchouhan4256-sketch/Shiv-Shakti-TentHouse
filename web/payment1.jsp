 
<%@page import="java.sql.*"%>
<%@include file="menu.jsp" %>
<%
             String s1=request.getParameter("n1");
             String s2=request.getParameter("n2");
             String s3=request.getParameter("n3");

            try{
            
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
                Statement st=con.createStatement();
                String q="select * from records where Name= '"+s1+"' AND Address='"+s2+"' ";
                ResultSet rs=st.executeQuery(q);
                %>
                <center>
             <%
                if(rs.next())
                {
                    String s4 =rs.getString("Paid_amount");
                    String s5 =rs.getString("Remaninig_amount");
                 %>   
                   <form action="payment11.jsp">
                    
                   <input type="hidden" name="n1" value="<%=s1%>">
                  <input type="hidden" name="n2" value="<%=s2%>">
                  <input type="hidden" name="n3" value="<%=s3%>">
                  <input type="hidden" name="n4" value="<%=s4%>">
                  <input type="hidden" name="n5" value="<%=s5%>">
                   <th colspan="2"> <input type="submit" value="Update" class="B"></th>
                    </form>
                  
               <%   
                }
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
                 </center>
                 </div>
                 </body>
                 </html>
