<%@page import="java.sql.*" %>
<%

    String username=request.getParameter("username");
    String password=request.getParameter("password");
    
    //session code
    session.setAttribute("session_username",username);
    
     try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn= DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");       
        Statement st=conn.createStatement();
        
        
        String sql="select * from users where username='"+username+"' and password='"+password+"'";
        ResultSet rs= st.executeQuery(sql);
     
    if(username.equals("Admin") && password.equals("admin123"))
        {
              response.sendRedirect("adminDashboard.jsp");
        }
         
    else if(rs.next())
    {
        
        if(rs.getString("USERNAME").equals(username) && rs.getString("PASSWORD").equals(password))
        {
            response.sendRedirect("employeeDashboard.jsp");
        }
        
        
     }//end of rs.next()
      else
        {
            response.sendRedirect("accessFail.html");   
        }
    }
    
     catch(Exception e)
     {
         out.println(e);
     }
    
   %>