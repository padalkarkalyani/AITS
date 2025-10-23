<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String fname=request.getParameter("fname");
            String lname=request.getParameter("lname");
            
            String branch=request.getParameter("branch");
            String phoneno=request.getParameter("phoneno");
            
            String email=request.getParameter("email");
            String registerfor=request.getParameter("registerfor");
            
            String trainingcost=request.getParameter("trainingcost");
            String gstamount=request.getParameter("gstamount");
            String finalcost=request.getParameter("finalcost");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into newcandidate(fname,lname,branch,phoneno,email,register_for,training_cost,gst_amount,final_cost)values('"+fname+"','"+lname+"','"+branch+"','"+phoneno+"','"+email+"','"+registerfor+"','"+trainingcost+"','"+gstamount+"','"+finalcost+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>