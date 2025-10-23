<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String paymentdate=request.getParameter("paymentdate");
            
            String companyname=request.getParameter("companyname");
            String companyservices=request.getParameter("companyservices");
            
            String ownerfname=request.getParameter("ownerfname");
            String ownerlname=request.getParameter("ownerlname");
            
            String paymentfor=request.getParameter("paymentfor");
            String paymode=request.getParameter("paymode");
            String payamount=request.getParameter("payamount");
            String paymentby=request.getParameter("paymentby");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into vendor_payment_entry(PAYMENT_DATE,COMPANY_NAME,COMPANY_SERVICES,OWNER_FNAME,OWNER_LNAME,PAYMENT_FOR,PAYMENT_MODE,PAYMENT_AMOUNT,PAYMENT_BY)values('"+paymentdate+"','"+companyname+"','"+companyservices+"','"+ownerfname+"','"+ownerlname+"','"+paymentfor+"','"+paymode+"','"+payamount+"','"+paymentby+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>