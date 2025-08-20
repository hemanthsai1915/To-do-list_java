<%
    session.invalidate();
    response.sendRedirect("index.jsp?msg=You have been logged out successfully");
%>
