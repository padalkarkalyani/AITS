<html>
    <body>
<%@page import="java.sql.*" %>

<%
    String fname=request.getParameter("fname");
    String lname=request.getParameter("lname");
    
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    
    String username=request.getParameter("username");
    String password=request.getParameter("password");
    
     try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into users(fname,lname,phoneno,email,username,password)values('"+fname+"','"+lname+"','"+phoneno+"','"+email+"','"+username+"','"+password+"')");
                
               response.sendRedirect("adminDashboard.jsp");
                
             
            }
            catch(Exception e){
                System.out.println(e);
            }   
%>
 </body>
</html>