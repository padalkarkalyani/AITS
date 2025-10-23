<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int uid= Integer.parseInt(request.getParameter("userid")); //hidden userid
            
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
                
                String sql="update users set fname='"+fname+"',lname='"+lname+"',phoneno='"+phoneno+"',email='"+email+"',username='"+username+"',password='"+password+"' where userid="+uid;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("DisplayUsers.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>