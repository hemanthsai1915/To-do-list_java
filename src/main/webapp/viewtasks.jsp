  <%@page import="dao.DAO" %>  
  <%@page import="java.sql.*" %> 
    
        <table class="table" id="customers" border=1>
       
      <thead>
     
      <tr>
       <th>Task</th>
       <th>Start-Date</th>
       <th>Start-Time</th>
        <th>End-Date</th>
        <th>End-Time</th>
        <th>Status</th>
      </tr>
    <%
    DAO d1=new DAO();
    String mail=(String)session.getAttribute("email");
    ResultSet r1=d1.select(mail);
    String stat;
    while(r1.next())
    {%>
   
        <tr>
      <td class="td"><%=r1.getString("task") %></td>
      <td class="td"><%=r1.getString("sdate")%></td>
      <td class="td"><%=r1.getString("starttime")%></td>
      <td class="td"><%=r1.getString("edate")%></td>
      <td class="td"><%=r1.getString("endtime")%></td>
      <td class="td"><%=r1.getString("status")%></td>
      <!--  <td class="td"><button id="toggleButton" onclick="toggleYesNo()">Not Done</button></td>-->
     </tr>
     <% }
    %>
  
      </thead>
       </table>