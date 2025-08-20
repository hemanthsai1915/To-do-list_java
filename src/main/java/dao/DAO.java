package dao;
import java.sql.*;
import dto.User;

import java.util.ArrayList;

import dto.Task;
public class DAO 
{
	private Connection con;
	public DAO()
	{
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Loaded...");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/javadb","root","1519");
			System.out.println("Connected");
		}catch(Exception ex)
		{
			ex.printStackTrace();
		}
	}
	//i want to store the register form details in database
	public boolean doRegister(String email,String password,String phone,String address)
	{
		boolean flag=false;
		try {
			PreparedStatement pstmt=con.prepareStatement("insert into register(email,password,phone,address) values(?,?,?,?)");
			pstmt.setString(1,email);
			pstmt.setString(2,password);
			pstmt.setString(3,phone);
			pstmt.setString(4,address);
			int r=pstmt.executeUpdate();
			if(r==1) {
				flag=true;
			}
		}catch(Exception ex)
		{
			ex.printStackTrace();
		}
		return flag;
	}
	public String loginCheck(String email,String password)
	{
		String desig=null;
		try {
			PreparedStatement pstmt=con.prepareStatement("select * from register where email=? and password=?");
			pstmt.setString(1,email);
			pstmt.setString(2,password);
			ResultSet rs=pstmt.executeQuery();
			
			if(rs.next())
			{
				desig=rs.getString("desig");
			}
		}catch (Exception e) {
			e.printStackTrace();
		}
		return desig;
	}
	public boolean updateToDo(int taskid,String email,String task,String sdate,String stime,String edate,String etime,String status) {
		boolean flag=false;
		try {
			
			String cmd="update tasks set task=?,startdate=?,starttime=?,enddate=?,endtime=?,status=? where task_id=?";	
	PreparedStatement pt=con.prepareStatement(cmd);	
	
	
	pt.setString(1,task);
	pt.setString(2,sdate);
	pt.setString(3,stime);
	pt.setString(4,edate);
	pt.setString(5,etime);
	pt.setString(6,status);
	pt.setInt(7,taskid);
	
	int r=pt.executeUpdate();
	if(r==1)
	{
		flag=true;
	}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return flag;
	}
	public boolean updateUsers(String email,String password,String phone,String address,String desig) {
		boolean flag=false;
		try {
			
			String cmd="update register set email=?,password=?,phone=?,address=?,desig=? where email=?";	
	PreparedStatement pt=con.prepareStatement(cmd);	
	
	
	pt.setString(1,email);
	pt.setString(2,password);
	pt.setString(3,phone);
	pt.setString(4,address);
	pt.setString(5,desig);
	pt.setString(6,email);
	
	
	int r=pt.executeUpdate();
	if(r==1)
	{
		flag=true;
	}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return flag;
	}
	public boolean deleteToDo(int taskid) {
		boolean flag=false;
		try {
		String cmd="delete from tasks where task_id=?";	
	PreparedStatement pt=con.prepareStatement(cmd);	
	
	
	pt.setInt(1, taskid);
	
	int r=pt.executeUpdate();
	if(r==1)
	{
		flag=true;
	}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return flag;
	}
	public boolean deleteUsers(String email) {
		boolean flag=false;
		try {
			
		String cmd="delete from register where email=? and email!=?";	
	PreparedStatement pt=con.prepareStatement(cmd);	
	
	
	pt.setString(1, email);
	pt.setString(2, "admin@gmail.com");
			
	int r=pt.executeUpdate();
	if(r==1)
	{
		flag=true;
	}
		}
		
		catch(Exception e) {
			e.printStackTrace();
		}
		return flag;
	}
	public boolean addTask(String email,String task,String sdate,String stime,String edate,String etime) {
		boolean flag=false;
		try {
			
	PreparedStatement pt=con.prepareStatement("insert into tasks(email,task,startdate,starttime,enddate,endtime) values(?,?,?,?,?,?)");	
	
	pt.setString(1, email);
	pt.setString(2,task);
	pt.setString(3,sdate);
	pt.setString(4, stime);
	pt.setString(5, edate);
	pt.setString(6,etime);
	
	int r=pt.executeUpdate();
	if(r==1)
	{
		flag=true;
	}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return flag;
	}
	public ResultSet select(String email)
	{
		ResultSet rs=null;
		try {
			PreparedStatement pt=con.prepareStatement("select *,DATE_FORMAT(startdate,'%d-%m-%Y') as sdate,DATE_FORMAT(enddate,'%d-%m-%Y') as edate from tasks where email=? order by startdate asc");
			pt.setString(1,email);
			 rs=pt.executeQuery();
			 
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return rs;
	}
	public ResultSet showusers()
	{
		ResultSet rs=null;
		try {
			PreparedStatement pt=con.prepareStatement("select * from register");
			
			 rs=pt.executeQuery();
			 
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return rs;
	}
	public ArrayList<Task> getAllTasks(String email) {
		
		ArrayList<Task> taskList=new ArrayList<Task>();
		try {
			
			Statement st=con.createStatement();
			ResultSet rs=st.executeQuery("select * from tasks where email='"+email+"'");
			while(rs.next()) {
				taskList.add(new Task(rs.getInt(1),rs.getString(2),rs.getString(3),rs.getString(4),rs.getString(5),rs.getString(6),rs.getString(7),rs.getString(8)));
				
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return taskList;
	}
public ArrayList<User> getAllUsers()
{
    ArrayList<User> users=new ArrayList<User>();
    try {
        PreparedStatement pstmt=con.prepareStatement("select * from register");
        ResultSet rs=pstmt.executeQuery();
        while(rs.next())
        {
            users.add(new User(rs.getString(1),rs.getString(2),rs.getString(3),rs.getString(4),rs.getString(5)));
        }
    }catch(Exception ex)
    {
        ex.printStackTrace();
    }
    return users;
}


	public static void main(String[] args) {
		new DAO();
	}
}