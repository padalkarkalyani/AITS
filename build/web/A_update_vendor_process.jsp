<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("vendorid")); //hidden vendorid
            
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
                
                String sql="update newvendor set company_name='"+companyname+"',company_location='"+companylocation+"',vendor_name='"+vendorname+"',official_phoneno='"+officialphoneno+"',company_website='"+companywebsite+"',company_address='"+companyaddress+"',services_type='"+servicestype+"',email='"+email+"' where vendorid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("A_display_vendor.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>