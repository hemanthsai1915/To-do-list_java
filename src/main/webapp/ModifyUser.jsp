<%@page import="dao.DAO" %>
<%

String email=request.getParameter("email");
String pwd=request.getParameter("password");
String phone=request.getParameter("phone");
String address=request.getParameter("address");
String desig=request.getParameter("desig");

String submit=request.getParameter("submit");
DAO dao=new DAO();
if(submit.equalsIgnoreCase("update"))
{
    if(dao.updateUsers(email,pwd,phone,address,desig))
    {
        //request.getRequestDispatcher("ViewToDos.jsp").forward(request,response);
        response.sendRedirect("editusers.jsp?msg=UpdatedSuccessfully");
    }else{
        response.sendRedirect("editusers.jsp?msg=UpdationFailed");
    }
    
}else if(submit.equalsIgnoreCase("delete"))
{
    if(dao.deleteUsers(email)){
        response.sendRedirect("editusers.jsp?msg=DeletedSuccessfully");
    }else{
        response.sendRedirect("editusers.jsp?msg=DeletionFailed");
    }
}else{
    out.println("Wrong Button You Have Clicked");
}
%>
