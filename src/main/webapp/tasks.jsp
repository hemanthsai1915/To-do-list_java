<%@page import="dto.Task"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dao.DAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
	<%@ include file="Usermenu2.jsp"%>
	<%
	String mail=(String)session.getAttribute("email");
	String msg=request.getParameter("msg");
		if(msg==null)
			msg="";
		DAO dao=new DAO();
		ArrayList<Task> tasksList=dao.getAllTasks(mail);
	%>
	<div class="row">
		
<table id="customers">
  <tr>
    <th>Task_id</th>
    <th>Task</th>
    <th>StartDate</th>
    <th>StartTime</th>
    <th>EndDate</th>
    <th>EndTime</th>
    <th>Status</th>
    <th colspan=2>Actions</th>
  </tr>
  <%
  		for(Task task:tasksList)
  		{
  %>    <form action="modify.jsp" method="post">
        <tr>
            <td>
                <input type="hidden" name="taskid" value="<%=task.getTask_id()%>">
             <%=task.getTask_id()%>
            </td>
            <td>
                <textarea name="task"><%=task.getTask()%></textarea>
            </td>
            <td>
                <input name="sdate" value="<%=task.getSdate()%>">
            </td>
            <td>
                <input name="stime" value="<%=task.getStime()%>">
            </td>
            
            <td>
                <input name="edate" value="<%=task.getEdate()%>">
            </td>
            <td>
                <input name="etime" value="<%=task.getEtime()%>">
            </td>
            <td>
                <input name="status" value="<%=task.getStatus()%>">
            </td>
            <td>
                <button type="submit" name="submit" value="update">Update</button>
            </td>
            <td><button type="submit" name="submit" value="delete">Delete</button></td>
        </tr>
        </form>

  <%
  		}
  %>
</table>
	</div>	
	</div>
</body>
</html>