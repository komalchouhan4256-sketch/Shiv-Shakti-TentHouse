
<html>
    <head>
        <link rel="stylesheet" href="abc.css"/>
    </head>
    <body>
        <div id= "mymenu" >
            <ul>
                <li>Home</li>
                <li><a href="login.jsp">Login</a></li>
                <li><a href="registration.jsp"> Registration </a></li>
                <li>About</li>
                <li>contact</li>
            </ul>
        </div>
                     
        <div>
            <center>
                <form action="logindemo2.jsp">
                    <table cellpadding="20px">
                                          <%
        String s=request.getParameter("s1");
        if(s!=null)
        {
         out.print("<h1>"+s+"</h1>");
        }
           %>
                        <tr>
                            <td>Enter Name</td>
                            <td><input type="text" name="n1" placeholder="Enter Name.." class="t1"></td>
                        </tr>
                        <tr>
                            <td>Enter Pass</td>
                            <td><input type="password" name="n2" placeholder="Enter Password.." class="t1"></td>
                        </tr>
                        <tr>
                            <th colspan="2"> <input type="submit" value="Login" class="B"></th>
                        </tr>
                    </table>
                    
                </form>
      
            </center>
        </div>
    </body>
</html>
    