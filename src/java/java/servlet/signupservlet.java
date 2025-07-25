package servlet;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.DriverManager;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class signupservlet  extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest req, 
            HttpServletResponse resp) throws ServletException, IOException
    {
    
    }
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response) throws ServletException,
            IOException
    {
        String name=request.getParameter("fnm");
    String sname=request.getParameter("lnm");
    String contact=request.getParameter("con");
    String aadhar=request.getParameter("adh");
    String email=request.getParameter("mail");
    String dob=request.getParameter("dob");
    String gender=request.getParameter("gen");
    String address=request.getParameter("add");
    String city=request.getParameter("city");
    String state=request.getParameter("state");
    String post=request.getParameter("post");
    String id=request.getParameter("id");
    String pwd=request.getParameter("pwd");


try{
Class.forName("com.mysql.jdbc.Driver");
        Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
        PreparedStatement st=con.prepareStatement("insert into userlogin values(?,?,?,?,?,?,?,?,?,?,?,?,?)");
        st.setString(1,name);
        st.setString(2,sname);
        st.setString(3,contact);
        st.setString(4,aadhar);
        st.setString(5,email);
        st.setString(6,dob);
        st.setString(7,gender);
        st.setString(8,address);
        st.setString(9, city);
        st.setString(10,state);
        st.setString(11,post);
        st.setString(12,id);
        st.setString(13,pwd);

        st.executeUpdate();
        con.close();
        response.sendRedirect("login.jsp");
        }catch(Exception ex){}
    
    }
    
}
