<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("employeeid")); //hidden employeeid
            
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
                
                String sql="update newemployee set fname='"+fname+"',lname='"+lname+"',phoneno='"+phoneno+"',email='"+email+"',pan_card='"+pancard+"',address='"+address+"',username='"+username+"',password='"+password+"' where employeeid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("A_display_employee.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>