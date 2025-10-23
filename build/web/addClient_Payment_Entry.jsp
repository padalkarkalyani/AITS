<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String paymentdate=request.getParameter("paymentdate");
            
            String fname=request.getParameter("fname");
            String lname=request.getParameter("lname");
            
            String paymentfor=request.getParameter("paymentfor");
            String paymode=request.getParameter("paymode");
            String payamount=request.getParameter("payamount");
            String paymentby=request.getParameter("paymentby");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into client_payment_entry(PAYMENT_DATE,FNAME,LNAME,PAYMENT_FOR,PAYMENT_MODE,PAYMENT_AMOUNT,PAYMENT_BY)values('"+paymentdate+"','"+fname+"','"+lname+"','"+paymentfor+"','"+paymode+"','"+payamount+"','"+paymentby+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>