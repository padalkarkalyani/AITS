<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String companyname=request.getParameter("companyname");
            String companylocation=request.getParameter("companylocation");
            
            String owner=request.getParameter("owner");
            String officialphoneno=request.getParameter("officialphoneno");
            
            String companywebsite=request.getParameter("companywebsite");
            String companyaddress=request.getParameter("companyaddress");
            
            String contactperson_name=request.getParameter("contactperson_name");
            String contactdesignation=request.getParameter("contactdesignation");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into newclient(company_name,company_location,owner,official_phoneno,company_website,company_address,contact_person_name,contact_designation)values('"+companyname+"','"+companylocation+"','"+owner+"','"+officialphoneno+"','"+companywebsite+"','"+companyaddress+"','"+contactperson_name+"','"+contactdesignation+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>