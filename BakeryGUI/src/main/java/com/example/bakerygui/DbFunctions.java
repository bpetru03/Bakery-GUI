package com.example.bakerygui;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;

public class DbFunctions {
    public Connection connectToDb(){
        Connection conn = null;
        try{
            Class.forName("org.postgresql.Driver");
            conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/bakery", "postgres", "pass");
            if(conn!=null){
                System.out.println("Connection established");
            }
            else{
                System.out.println("Connection failed !!");
            }

        }catch(Exception e){
            System.out.println(e);
        }

        return conn;
    }

    public ArrayList<DetailedOrder> readDataDetailedOrders(Connection conn, int order_id){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = String.format("select * from order_products where order_id = %d;", order_id);
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            ArrayList<DetailedOrder> outputList = new ArrayList<DetailedOrder>();

            while(rs.next()){
                Double quantityAux = Double.parseDouble(rs.getString("quantity"));
                int quantity = quantityAux.intValue();
                int product_id = Integer.parseInt(rs.getString("product_id"));

                String queryAux = String.format("select * from products where id = %d;", product_id);
                Statement statementAux = conn.createStatement();
                ResultSet rsAux = statementAux.executeQuery(queryAux);
                rsAux.next();
                String product = rsAux.getString("name");


                DetailedOrder entry = new DetailedOrder(quantity, product);
                outputList.add(entry);
            }

            return outputList;

        }catch(Exception e){
            System.out.println(e);
            return null;
        }
    }

    public ArrayList<Order> readDataOrders(Connection conn){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = "select * from orders;";
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            ArrayList<Order> outputList = new ArrayList<Order>();

            while(rs.next()){
                int id = Integer.parseInt(rs.getString("id"));
                double value = Double.parseDouble(rs.getString("value"));
                String order_date = rs.getString("order_date");
                int employee_id = Integer.parseInt(rs.getString("employee_id"));
                int customer_id  = Integer.parseInt(rs.getString("customer_id"));

                String queryAux = String.format("select * from employees where id = %d;", employee_id);
                Statement statementAux = conn.createStatement();
                ResultSet rsAux = statementAux.executeQuery(queryAux);
                rsAux.next();
                String employee = rsAux.getString("name");

                queryAux = String.format("select * from customers where id = %d;", customer_id);
                statementAux = conn.createStatement();
                rsAux = statementAux.executeQuery(queryAux);
                rsAux.next();
                String customer = rsAux.getString("name");

                Order entry = new Order(customer, employee, order_date, id, value);
                outputList.add(entry);
            }

            return outputList;

        }catch(Exception e){
            System.out.println(e);
            return null;
        }
    }

    public ArrayList<String> readNames(Connection conn, String tableName){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = String.format("select * from %s;", tableName);
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            ArrayList<String> outputList = new ArrayList<String>();

            while(rs.next()){
                String entry = rs.getString("name");
                outputList.add(entry);
            }

            return outputList;

        }catch(Exception e){
            System.out.println(e);
            return null;
        }
    }

    public void insertOrderRow(Connection conn, int customer_id, int employee_id, double value, String date){
        Statement statement;
        try{
            String query = String.format("insert into orders(employee_id, customer_id, value, order_date) values(%d, %d, %f, '%s');", employee_id, customer_id, value, date);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Row inserted");
        }catch(Exception e){
            System.out.println(e);
        }
    }

    public double getProductValue(Connection conn, String productName){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = String.format("select * from products where name = '%s';", productName);
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            double output = 0;

            while(rs.next()){
                output = Double.parseDouble(rs.getString("price"));
            }

            return output;

        }catch(Exception e){
            System.out.println(e);
            return 0;
        }
    }

    public int getCustomerId(Connection conn, String customerName){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = String.format("select * from customers where name = '%s';", customerName);
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            int output = 0;

            while(rs.next()){
                output = Integer.parseInt(rs.getString("id"));
            }

            return output;

        }catch(Exception e){
            System.out.println(e);
            return 0;
        }
    }

    public int getEmployeeId(Connection conn, String employeeName){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = String.format("select * from employees where name = '%s';", employeeName);
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            int output = 0;

            while(rs.next()){
                output = Integer.parseInt(rs.getString("id"));
            }

            return output;

        }catch(Exception e){
            System.out.println(e);
            return 0;
        }
    }

    public int getProductId(Connection conn, String productName){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = String.format("select * from products where name = '%s';", productName);
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            int output = 0;

            while(rs.next()){
                output = Integer.parseInt(rs.getString("id"));
            }

            return output;

        }catch(Exception e){
            System.out.println(e);
            return 0;
        }
    }

    public void insertOrderProductsRow(Connection conn, int order_id, int product_id, int quantity){
        Statement statement;
        try{
            String query = String.format("insert into order_products(order_id, product_id, quantity) values(%d, %d, %d);", order_id, product_id, quantity);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Row inserted");
        }catch(Exception e){
            System.out.println(e);
        }
    }

    public int getHighestOrderId(Connection conn){
        Statement statement;
        ResultSet rs = null;
        try{
            String query = "select * from orders";
            statement = conn.createStatement();
            rs = statement.executeQuery(query);

            int output = 0;

            while(rs.next()){
                int id = Integer.parseInt(rs.getString("id"));
                if(id > output) output = id;
            }

            return output;

        }catch(Exception e){
            System.out.println(e);
            return 0;
        }
    }

    public void deleteOrderById(Connection conn, int id) {
        Statement statement;
        try {
            String query = String.format("delete from orders where id = %d;", id);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Successfully deleted");

        } catch (Exception e) {
            System.out.println(e);
        }
    }

    public void deleteOrderProducts(Connection conn, int order_id, int product_id) {
        Statement statement;
        try {
            String query = String.format("delete from order_products where order_id = %d and product_id = %d;", order_id, product_id);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Successfully deleted");

        } catch (Exception e) {
            System.out.println(e);
        }
    }

    public void updateCustomer(Connection conn, int order_id, int customer_id){
        Statement statement;
        try{
            String query = String.format("update orders set customer_id = %d where id = %d", customer_id, order_id);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Data updated");
        }catch(Exception e){
            System.out.println(e);
        }
    }

    public void updateEmployee(Connection conn, int order_id, int employee_id){
        Statement statement;
        try{
            String query = String.format("update orders set employee_id = %d where id = %d", employee_id, order_id);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Data updated");
        }catch(Exception e){
            System.out.println(e);
        }
    }

    public void updateDate(Connection conn, int order_id, String date){
        Statement statement;
        try{
            String query = String.format("update orders set order_date = '%s' where id = %d", date, order_id);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Data updated");
        }catch(Exception e){
            System.out.println(e);
        }
    }

    public void updateValue(Connection conn, int order_id, double value){
        Statement statement;
        try{
            String query = String.format("update orders set value = %f where id = %d", value, order_id);
            statement = conn.createStatement();
            statement.executeUpdate(query);
            System.out.println("Data updated");
        }catch(Exception e){
            System.out.println(e);
        }
    }
}
