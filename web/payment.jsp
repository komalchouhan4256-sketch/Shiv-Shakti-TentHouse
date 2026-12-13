
<html>
    <head>
        <link rel="stylesheet" href="abc.css"/>
    </head>
<body>
     <%@include file="menu.jsp" %>

     <div id="mydata">
            <center>
                <form action="payment1.jsp">
                    <table cellpadding="20px">
                        <tr>
                            <td>Enter Name</td>
                            <td><input type="text" name="n1" placeholder="Enter Name..." class="t1"></td>
                        </tr>
                        
                        <tr>
                            <td>Enter village</td>
                            <td><input type="text" name="n2" placeholder="Enter village..." class="t1"></td>
                        </tr>
                      
                        <tr>
                            <td>Enter Payment</td>
                            <td><input type="text" name="n3" placeholder="Enter Payment..." class="t1"></td>
                        </tr>


                        <tr>
                        
                            <th colspan="2"> <input type="submit" value="Update" class="B"></th>
                        </tr>
                    </table>
                </form>
            </center>
        </div>
   
</body>
</<html>