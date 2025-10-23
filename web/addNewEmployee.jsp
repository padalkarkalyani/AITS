<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String fname=request.getParameter("fname");
            String lname=request.getParameter("lname");
            
            String phoneno=request.getParameter("phoneno");
            String email=request.getParameter("email");
            
            String pancard=request.getParameter("pancard");
            String address=request.getParameter("address");
            
            String username=request.getParameter("username");
            String password=request.getParameter("password");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into newemployee(fname,lname,phoneno,email,pan_card,address,username,password)values('"+fname+"','"+lname+"','"+phoneno+"','"+email+"','"+pancard+"','"+address+"','"+username+"','"+password+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>