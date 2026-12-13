<%
     HttpSession Session = request.getSession();
        String s=(String)Session.getAttribute("un");
        //if(ck!=null)
        if(s!=null)
        {
       %>

<html>
    <head>
        <link rel="stylesheet" href="abc.css"/>
    </head>
    <body>
<div id="mymenu">
        <ul>
                   <li>Home</li>
                    <li><a href="allbillphoto.jsp">Bills</a></li>
                   
                   <li><a href="bill.jsp">New Bill</a></li>
                     <li><a href="payment.jsp">Payment</a></li>
                   <li><a href="insertdemo.jsp">Insert</a></li>
                   <li><a href="searchdemo1.jsp">Search Village</a></li>
                   <li><a href="searchdemo2.jsp">Search Name</a></li>
                   <li><a href="refresh.jsp">Showall</a></li>
                   <li><a href="updatedemo.jsp">Update</a></li>
                   <li><a href="deletedemo.jsp">Delete</a></li>
                   <li><a href="logout.jsp">Logout</a></li>
                   <li>About</li>
                   <li>contact</li>
              
        </ul>
    </div>
                   <center>
 
        <h1>WelCome <%=s%> </h1>
              
            </center>
 
        
    </body>
</html>

            
            <%
                }
        else
        {
            out.print("you want to hack my project");
        }
%>