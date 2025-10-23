<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("entryid")); //hidden candidateid
            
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
                
                String sql="update vendor_payment_entry set PAYMENT_DATE='"+paymentdate+"',COMPANY_NAME='"+companyname+"',COMPANY_SERVICES='"+companyservices+"',OWNER_FNAME='"+ownerfname+"',OWNER_LNAME='"+ownerlname+"',PAYMENT_FOR='"+paymentfor+"',PAYMENT_MODE='"+paymode+"',PAYMENT_AMOUNT='"+payamount+"',PAYMENT_BY='"+paymentby+"' where entryid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("A_display_vendor_payment.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>