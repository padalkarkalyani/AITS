<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("clientid")); //hidden clientid
            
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
                
                String sql="update newclient set company_name='"+companyname+"',company_location='"+companylocation+"',owner='"+owner+"',official_phoneno='"+officialphoneno+"',company_website='"+companywebsite+"',company_address='"+companyaddress+"',contact_person_name='"+contactperson_name+"',contact_designation='"+contactdesignation+"' where clientid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("A_display_client.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>