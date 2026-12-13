<html>
    <head>
        <link rel="stylesheet" href="abc.css"/>
         <script type="text/javascript" src="xyz.js">
                </script>

    </head>    
    <body>
        <div id="mymenu">
            <ul>
                <li>Home</li>
                <li> <a href="login.jsp">login</a></li>
                <li> <a href="registration.jsp">registration</a></li>
                <li>About</li>
                <li>contact</li>  
            </ul>
        </div>
        <div id="mydata">
            <center>
                <form action="registration2.jsp" name="form1">
                    <table cellpadding="20px">
                        <tr>
                            <td>Enter Name</td>
                            <td><input type="text" name="u1" id="u1" placeholder="Enter Name.." class="t1">
                              <br><br><span id="s1"> </span></td>
                 
                        </tr>
                        <tr>
                            <td>Enter Pass</td>
                            <td><input type="text" name="u2" id="u2" placeholder="Enter Password.." class="t1">
                              <br><br><span id="s2"> </span></td>
                 
                        </tr>
                        <tr>
                            <td>Enter Contact</td>
                            <td><input type="text" name="u3" placeholder="Enter Contact.." class="t1"></td>
                        </tr>
                        <tr>
                            <th colspan="2"> <input type="button" onclick="demo()" value="Insert Data" class="B"></th>
                        </tr>
                    </table>
                </form>
            </center>
        </div>
    </body>
</html>