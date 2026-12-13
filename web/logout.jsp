<%
    
HttpSession Session = request.getSession();
        Session.invalidate();
         
        response.sendRedirect("login.jsp");

    %>