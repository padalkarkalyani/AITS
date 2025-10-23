<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String companyname=request.getParameter("companyname");
            String companylocation=request.getParameter("companylocation");
            
            String vendorname=request.getParameter("vendorname");
            String officialphoneno=request.getParameter("officialphoneno");
            
            String companywebsite=request.getParameter("companywebsite");
            String companyaddress=request.getParameter("companyaddress");
            
            String servicestype=request.getParameter("servicestype");
            String email=request.getParameter("email");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into newvendor(company_name,company_location,vendor_name,official_phoneno,company_website,company_address,services_type,email)values('"+companyname+"','"+companylocation+"','"+vendorname+"','"+officialphoneno+"','"+companywebsite+"','"+companyaddress+"','"+servicestype+"','"+email+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>