<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.PreparedStatement"%>
<%@ page import="java.sql.DriverManager"%>
<% 
    String id=request.getParameter("id");
    String pname=request.getParameter("pname");
    String jobname=request.getParameter("jname");
    String jobdetail=request.getParameter("jdetail");
    String time=request.getParameter("time");
    String amount=request.getParameter("amt");
    String status=request.getParameter("Status");
    String address=request.getParameter("paddress");
    String contact=request.getParameter("con");
    String jobid=request.getParameter("jobid");
    


Class.forName("com.mysql.jdbc.Driver");
        Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
        PreparedStatement st=con.prepareStatement("insert into postjob values(?,?,?,?,?,?,?,?,?,?)");
        st.setString(1,id);
        st.setString(2,pname);
        st.setString(3,jobname);
        st.setString(4,jobid);
        st.setString(5,jobdetail);
        st.setString(6,time);
        st.setString(7,amount);
        st.setString(8,address);
        st.setString(9,contact);
        st.setString(10,status);
        st.executeUpdate();
        con.close();
        response.sendRedirect("complain.jsp");
       %>