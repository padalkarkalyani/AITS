<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("entryid")); //hidden candidateid
            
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
                
                String sql="update employee_payment_entry set PAYMENT_DATE='"+paymentdate+"',FNAME='"+fname+"',LNAME='"+lname+"',WAGES='"+wages+"',WDAYS='"+wdays+"',INCENTIVE='"+incentive+"',TOTAL_PAYMENT='"+totalpayment+"',PAYMENT_MODE='"+paymode+"',PAYMENT_BY='"+paymentby+"' where entryid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("A_display_employee_payment.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>