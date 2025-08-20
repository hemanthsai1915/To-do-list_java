<%
    String email=(String)session.getAttribute("email");
if(email==null)
{
	response.sendRedirect("index.jsp?msg=Session Invalid no cheating");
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
        <li><a href="Logout.jsp"><img src="images/logout.png" alt="log" style="height:20px;width:20px;margin-left:-10px;margin-top:10px;"></a></li>
       
        <li style="padding-left: 50vw">
                <span style="color:orange;">Active User</span>&nbsp;:&nbsp; <%=email%>
        </li>
    </ul>
    
</div>
