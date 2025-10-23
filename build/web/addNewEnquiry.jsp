<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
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
                
                int i=st.executeUpdate("insert into newenquiry(fname,lname,branch,phoneno,email,gender,candidateinfo,suggestedinfo,status)values('"+fname+"','"+lname+"','"+branch+"','"+phoneno+"','"+email+"','"+gender+"','"+candidateinfo+"','"+suggestedinfo+"','"+status+"' )");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>