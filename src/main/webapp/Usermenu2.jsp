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
        <li><img src="images/logout.png" alt="log" style="height:20px;width:20px;margin-left:-10px;margin-top:10px;"></li>
        <li><a href="UserHome.jsp">Home</a><img src="images/house.png" style="height:20px;width:20px;margin-top:10px;"></li>
        <li style="padding-left: 40vw">
                <span style="color:orange;">Active User</span>&nbsp;:&nbsp; <%=email%>
        </li>
    </ul>
    
</div>
