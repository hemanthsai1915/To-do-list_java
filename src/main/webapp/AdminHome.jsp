<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.util.ArrayList"%>
<%@page import="dao.DAO" %>
<%@page import="java.sql.*" %>
<%@page import="dto.User"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ToDoList-IndexPage</title>
<link rel="icon" href="images/logo.png">
<link rel="stylesheet" href="css/style.css">
</head>
<body style="background-image:url('images/welcome.jpg');background-size:cover;">
<div class="main">
    <%@ include file="adminmenu.jsp"%>
    <%
    String msg=request.getParameter("msg");
    if(msg==null)
        msg="";
    DAO dao=new DAO();
    ArrayList<User> users=dao.getAllUsers();


    %>
    <div class="row">
    <button  onclick="toggletable()">Display/Hide Users</button>
     <a href="editusers.jsp" target="self" ><button style="background-color:red">Edit</button></a>
 <div id="tabletog">
 <%@ include file="viewusers.jsp" %>
      
        </div>

</div>
</div>
<script>
function toggletable() {
    var table= document.getElementById("tabletog");
    if (table.style.display === "none") {
        table.style.display = "block";
    } else {
        table.style.display = "none";
    }
}
function toggleYesNo() {
	  var button = document.getElementById("toggleButton");
	  if (button.textContent.trim() === "Not Done") {
	    button.textContent = "Done";
	    button.style.backgroundColor="green";
	    // Perform other actions for No
	    console.log("Button changed to No");
	  } else {
	    button.textContent = "Not Done";
	    button.style.backgroundColor="red";
	    // Perform other actions for Yes
	    console.log("Button changed to Yes");
	  }
	}
</script>
</body>
</html>
