<%@page import="dao.DAO" %>

<%
String email=(String)session.getAttribute("email");
if(email!=null){
	String task=request.getParameter("task");
	String sdate=request.getParameter("startdate");
	String stime=request.getParameter("starttime");
	String edate=request.getParameter("enddate");
	String etime=request.getParameter("endtime");
	DAO d1=new DAO();
	boolean flag=d1.addTask(email,task, sdate, stime, edate, etime);
	if(flag)
	{
		response.sendRedirect("UserHome.jsp?msg=task added");
	}
}
	else
	{
		response.sendRedirect("UserHome.jsp?msg=not inserted");
	}
		

%>