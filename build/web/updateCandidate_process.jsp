<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("candidateid")); //hidden candidateid
            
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
                
                String sql="update newcandidate set fname='"+fname+"',lname='"+lname+"',branch='"+branch+"',phoneno='"+phoneno+"',email='"+email+"',register_for='"+registerfor+"',training_cost='"+trainingcost+"',gst_amount='"+gstamount+"',final_cost='"+finalcost+"' where candidateid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("displayCandidate.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>