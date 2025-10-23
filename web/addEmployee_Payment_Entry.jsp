<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String paymentdate=request.getParameter("paymentdate");
            
            String fname=request.getParameter("fname");
            String lname=request.getParameter("lname");
            
            String wages=request.getParameter("wages");
            String wdays=request.getParameter("wdays");
            
            String incentive=request.getParameter("incentive");
            String totalpayment=request.getParameter("totalpayment");
            String paymode=request.getParameter("paymode");
            String paymentby=request.getParameter("paymentby");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into employee_payment_entry(PAYMENT_DATE,FNAME,LNAME,WAGES,WDAYS,INCENTIVE,TOTAL_PAYMENT,PAYMENT_MODE,PAYMENT_BY)values('"+paymentdate+"','"+fname+"','"+lname+"','"+wages+"','"+wdays+"','"+incentive+"','"+totalpayment+"','"+paymode+"','"+paymentby+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>