  <%@page import="dao.DAO" %>  
  <%@page import="java.sql.*" %> 
    
        <table class="table users" id="customers" border=1>
       
      <thead>
     
      <tr>
       <th>Email</th>
       <th>Password</th>
       <th>Phone</th>
        <th>Address</th>
        <th>Desig</th>
        
      </tr>
    <%
    DAO d1=new DAO();
    String mail=(String)session.getAttribute("email");
    ResultSet r1=d1.showusers();
    
    while(r1.next())
    {%>
   
        <tr>
      <td class="td"><%=r1.getString("email") %></td>
      <td class="td"><%=r1.getString("password")%></td>
      <td class="td"><%=r1.getString("phone")%></td>
      <td class="td"><%=r1.getString("address")%></td>
      <td class="td"><%=r1.getString("desig")%></td>
      
      <!--  <td class="td"><button id="toggleButton" onclick="toggleYesNo()">Not Done</button></td>-->
     </tr>
     <% }
    %>
  
      </thead>
       </table>