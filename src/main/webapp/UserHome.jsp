<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="dao.DAO" %>
<%@page import="java.sql.*" %>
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
    <%@ include file="Usermenu.jsp"%>
    <%
    String msg=request.getParameter("msg");
    if(msg==null)
        msg="";
    %>
    <div class="row">
    
    <div class="col2">
        <h5><%=msg%></h5>
        <h3>Add ToDo List</h3>
        <form action="addToDo.jsp" method="post">
            <div class="mb">
                <textarea name="task" id="" placeholder="Task To Complete: "></textarea>
            </div>
            <div class="mb">
                <label for="startdate">StartDate:</label>
                <input type="date" name="startdate">
            </div>
            <div class="mb">
                <label for="starttime">StartTime:</label>
                <input type="time" name="starttime">
            </div>

            <div class="mb">
                <label for="enddate">EndDate:</label>
                <input type="date" name="enddate">
            </div>
            <div class="mb">
                <label for="endtime">EndTime:</label>
                <input type="time" name="endtime">
            </div>
            <div class="mb">
                <button type="submit">Add</button>
                <button type="reset">Clear</button>
            </div>
    </form>
    </div>
      <div class="col1">
      <button  onclick="toggletable()">Display/Hide Tasks</button>
     <a href="tasks.jsp"  > <button style="background-color:red">Edit</button></a>
      <div id="tabletog">
      <%@ include file="viewtasks.jsp" %>
        </div>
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
