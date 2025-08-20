<%@page import="dao.DAO" %>
<%
String email=(String)session.getAttribute("email");
String taskid=request.getParameter("taskid");
String task=request.getParameter("task");
String sdate=request.getParameter("sdate");
String stime=request.getParameter("stime");
String edate=request.getParameter("edate");
String etime=request.getParameter("etime");
String status=request.getParameter("status");
String submit=request.getParameter("submit");
DAO dao=new DAO();
if(submit.equalsIgnoreCase("update"))
{
    if(dao.updateToDo(Integer.parseInt(taskid),email,task, sdate, stime, edate, etime, status))
    {
        //request.getRequestDispatcher("ViewToDos.jsp").forward(request,response);
        response.sendRedirect("tasks.jsp?msg=UpdatedSuccessfully");
    }else{
        response.sendRedirect("tasks.jsp?msg=UpdationFailed");
    }
    
}else if(submit.equalsIgnoreCase("delete"))
{
    if(dao.deleteToDo(Integer.parseInt(taskid))){
        response.sendRedirect("tasks.jsp?msg=DeletedSuccessfully");
    }else{
        response.sendRedirect("tasks.jsp?msg=DeletionFailed");
    }
}else{
    out.println("Wrong Button You Have Clicked");
}
%>
