<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            
            String pettycash_date=request.getParameter("pettycash_date");
            String deptname=request.getParameter("deptname");
            
            String productname=request.getParameter("productname");
            String productrate=request.getParameter("productrate");
            
            String productqty=request.getParameter("productqty");
            String productbill=request.getParameter("productbill");
            
            String empname=request.getParameter("empname");
            String need=request.getParameter("need");
            
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                int i=st.executeUpdate("insert into petty_cash_entry(PETTY_CASH_DATE,DEPT_NAME,PRODUCT_NAME,PRODUCT_RATE,PRODUCT_QTY,PRODUCT_BILL,EMP_NAME,NEED)values('"+pettycash_date+"','"+deptname+"','"+productname+"','"+productrate+"','"+productqty+"','"+productbill+"','"+empname+"','"+need+"')");
                
                response.sendRedirect("employeeDashboard.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>