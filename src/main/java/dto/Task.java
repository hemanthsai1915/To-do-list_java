package dto;

import java.sql.*;
import java.util.ArrayList;

public class Task {
int task_id;
Connection con;
private String email,task,sdate,stime,edate,etime,status;
public Task(int task_id,String email, String task, String sdate, String stime, String edate, String etime, String status) {
	super();
	this.task_id = task_id;
	this.task=task;
	this.email = email;
	this.sdate = sdate;
	this.stime = stime;
	this.edate = edate;
	this.etime = etime;
	this.status = status;
}
public int getTask_id() {
	return task_id;
}
public void setTask_id(int task_id) {
	this.task_id = task_id;
}
public String getEmail() {
	return email;
}
public void setEmail(String email) {
	this.email = email;
}
public String getTask() {
	return task;
}
public void setTask(String task) {
	this.task = task;
}
public String getSdate() {
	return sdate;
}
public void setSdate(String sdate) {
	this.sdate = sdate;
}
public String getStime() {
	return stime;
}
public void setStime(String stime) {
	this.stime = stime;
}
public String getEdate() {
	return edate;
}
public void setEdate(String edate) {
	this.edate = edate;
}
public String getEtime() {
	return etime;
}
public void setEtime(String etime) {
	this.etime = etime;
}
public String getStatus() {
	return status;
}
public void setStatus(String status) {
	this.status = status;
}

}
