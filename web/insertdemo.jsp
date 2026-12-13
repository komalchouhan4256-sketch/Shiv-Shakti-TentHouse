<html>
    <head>
        <link rel="stylesheet" href="abc.css"/>
    </head>
</html>
<body>
       <%@include file="menu.jsp" %>

     <div id="mydata">
            <center>
                <form action="insertdemo1.jsp">
                    <table cellpadding="20px">
                        
                        <tr>
                            <td>Enter Billno</td>
                            <td><input type="text" name="n1" placeholder="Enter Billno" class="t1"></td>
                        </tr><tr>
                            <td>Enter Name</td>
                            <td><input type="text" name="n2" placeholder="Enter Name" class="t1"></td>
                        </tr>
                        <tr>
                            <td>Enter village</td>
                            <td><input type="text" name="n3" placeholder="Enter village.." class="t1"></td>
                        </tr>
                        <tr>
                            <td>Enter Cnn</td>
                            <td><input type="text" name="n4" placeholder="Enter Cnn.." class="t1"></td>
                        </tr>
                        <tr>
                            <td>Enter TotalAmount</td>
                            <td><input type="text" name="n5" placeholder="Enter Amount.." class="t1"></td>
                        </tr>
                        <tr>
                            <td>Enter Paid Amount</td>
                            <td><input type="text" name="n6" placeholder="Enter  Paid Amount.." class="t1"></td>
                        </tr>
                            <td>Enter Due Amount</td>
                            <td><input type="text" name="n7" placeholder="Enter  Due Amount.." class="t1"></td>
                        </tr>


                        <tr>
                            <th colspan="2"> <input type="submit" value="Insert Data" class="B"></th>
                        </tr>
                    </table>
                </form>
            </center>
        </div>
   
</body>
</<html>

