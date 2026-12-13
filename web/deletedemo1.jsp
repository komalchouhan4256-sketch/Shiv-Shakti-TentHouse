
<%@page import="java.sql.*"%>
<%@include file="menu.jsp" %>
<%
     
            String s2=request.getParameter("n1");
            String s3=request.getParameter("n2");
            
            try{
            
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///shivshakti","root","Root");
                Statement st=con.createStatement();
                String q="delete from records where Name='"+s2+"' AND Address='"+s3+"'";
                
                           int x = st.executeUpdate(q);
                if(x>0)
                {
             response.sendRedirect("showall.jsp");
                }
                else
                { 
                %>
                <center>
                    <%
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
