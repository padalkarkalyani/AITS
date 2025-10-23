<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("enquiryid")); //hidden userid
            
            String fname=request.getParameter("fname");
            String lname=request.getParameter("lname");
            
            String branch=request.getParameter("branch");
            String phoneno=request.getParameter("phoneno");
            
            String email=request.getParameter("email");
            String gender=request.getParameter("gender");
            
            String candidateinfo=request.getParameter("candidateinfo");
            String suggestedinfo=request.getParameter("suggestedinfo");
            
            String status=request.getParameter("status");
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                String sql="update newenquiry set fname='"+fname+"',lname='"+lname+"',branch='"+branch+"',phoneno='"+phoneno+"',email='"+email+"',gender='"+gender+"',candidateinfo='"+candidateinfo+"',suggestedinfo='"+suggestedinfo+"',status='"+status+"' where enquiryid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("displayEnquiry.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>