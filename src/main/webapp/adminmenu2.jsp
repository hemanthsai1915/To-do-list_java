<%
    String email=(String)session.getAttribute("email");
if(email==null)
{
	response.sendRedirect("index.jsp?msg=you can't cheat me yaar");
}
%>

<div class="header">
    <ul class="navbar-nav">
        <li>
            <img class="navbar-brand" alt="" src="images/logo.png">
        </li>
        
        <li>
            <a href="Logout.jsp">Logout</a>
        </li>
        <li><a href="AdminHome.jsp">Home</a></li>
        <li style="padding-left: 40vw">
                <span style="color:orange;">Active User</span>&nbsp;:&nbsp; <%=email%>
        </li>
    </ul>
    
</div>
