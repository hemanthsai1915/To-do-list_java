<%@ page import="java.util.ArrayList" %>
<%@ page import="dao.DAO" %>
<%@ page import="java.sql.*" %>
<%@ page import="dto.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ToDoList-IndexPage</title>
<link rel="icon" href="images/logo.png">
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="main">
	<%@ include file="adminmenu2.jsp"%>
	<%
	String mail=(String)session.getAttribute("email");
	String msg=request.getParameter("msg");
		if(msg==null)
			msg="";
		DAO dao=new DAO();
		ArrayList<User> users=dao.getAllUsers();
	%>
	<div class="row">
<table id="customers">
  <tr>
    <th>Email</th>
    <th>Password</th>
    <th>Phone</th>
    <th>Address</th>
    <th>Desig</th>
    <th colspan="2">Actions</th>
  </tr>
  
  <% 
  for(User user:users) { %>
    <tr>
      <form action="ModifyUser.jsp" method="post">
        <td>
          <input type="hidden" name="email" value="<%=user.getEmail()%>">
          <%=user.getEmail()%>
        </td>
        <td>
          <textarea name="password"><%=user.getPassword()%></textarea>
        </td>
        <td>
          <input name="phone" value="<%=user.getPhone()%>">
        </td>
        <td>
          <textarea name="address"><%=user.getAddress()%></textarea>
        </td>
        <td>
          <input name="desig" value="<%=user.getDesig()%>">
        </td>
        <td>
          <button type="submit" name="submit" value="update">Update</button>
        </td>
        <td>
          <button type="submit" name="submit" value="delete">Delete</button>
        </td>
      </form>
    </tr>
  <% } %>
</table>
</div>	
	</div>
</body>
</html>