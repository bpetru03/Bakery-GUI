package com.example.bakerygui;

import javafx.collections.ObservableList;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.fxml.Initializable;
import javafx.scene.Node;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.*;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;

import java.io.IOException;
import java.net.URL;
import java.sql.Connection;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Objects;
import java.util.ResourceBundle;

public class SceneEditOrderController implements Initializable {

    @FXML
    private ChoiceBox<String> chooseCustomer;

    @FXML
    private ChoiceBox<String> chooseEmployee;

    @FXML
    private DatePicker orderDatePicker;

    @FXML
    private TextField newValueTextField;

    @FXML
    private TextField orderIdTextField;

    @FXML
    private ChoiceBox<String> chooseItemToAdd;

    @FXML
    private ChoiceBox<String> chooseItemToDelete;

    @FXML
    private TextField itemQuantityTextField;

    @FXML
    private TableColumn<DetailedOrder, String> productName;

    @FXML
    private TableColumn<DetailedOrder, Integer> quantity;

    @FXML
    private TableView<DetailedOrder> table;

    DbFunctions db = new DbFunctions();
    Connection conn = db.connectToDb();

    public void back(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("Scene1.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
    }

    public void editCustomer(ActionEvent e) throws Exception{
        String customer = chooseCustomer.getValue();
        String orderId = orderIdTextField.getText();
        int customerId = db.getCustomerId(conn, customer);


        try {
            int d = Integer.parseInt(orderId);
            if(d < 1) throw new NumberFormatException();

            if(customer == null) throw new NumberFormatException();

            db.updateCustomer(conn, d, customerId);

        } catch (NumberFormatException nfe) {
            System.out.println("Unaccepted input!!!");
        }
    }

    public void editEmployee(ActionEvent e) throws Exception{
        String employee = chooseEmployee.getValue();
        String orderId = orderIdTextField.getText();
        int customerId = db.getEmployeeId(conn, employee);


        try {
            int d = Integer.parseInt(orderId);
            if(d < 1) throw new NumberFormatException();
            if(employee == null) throw new NumberFormatException();

            db.updateEmployee(conn, d, customerId);

        } catch (NumberFormatException nfe) {
            System.out.println("Unaccepted input!!!");
        }
    }

    public void editDate(ActionEvent e) throws Exception{
        LocalDate date = orderDatePicker.getValue();
        String orderId = orderIdTextField.getText();

        try {
            int d = Integer.parseInt(orderId);
            if(d < 1) throw new NumberFormatException();

            LocalDate year = LocalDate.of(2024, 1, 1);
            if(date == null) throw new NumberFormatException();
            if(date.isBefore(year)) throw new NumberFormatException();

            db.updateDate(conn, d, date.toString());

        } catch (NumberFormatException nfe) {
            System.out.println("Unaccepted input!!!");
        }
    }

    public void editValue(ActionEvent e) throws Exception{
        String value = newValueTextField.getText();
        String orderId = orderIdTextField.getText();

        try {
            int dOrderId = Integer.parseInt(orderId);
            if(dOrderId < 1) throw new NumberFormatException();
            double dValue = Double.parseDouble(value);
            if(dValue < 1 || dValue > 100000) throw new NumberFormatException();

            db.updateValue(conn, dOrderId, dValue);

        } catch (NumberFormatException nfe) {
            System.out.println("Unaccepted input!!!");
        }
    }

    int nr = 0;

    public void showItems(ActionEvent e) throws Exception{
        String fieldInput = orderIdTextField.getText();

        try{
            int order_id = Integer.parseInt(fieldInput);
            if(order_id < 1) throw new NumberFormatException();
            else{
                table.getItems().clear();
                ArrayList<DetailedOrder> initialData = db.readDataDetailedOrders(conn, order_id);
                table.getItems().addAll(initialData);
                ArrayList<String> productNames = db.readNames(conn, "products");
                for(String s : productNames){
                    boolean ok = false;
                    for(DetailedOrder item : initialData){
                        if(Objects.equals(s, item.getProdName())) ok = true;
                    }
                    if(ok) chooseItemToDelete.getItems().add(s);
                    else chooseItemToAdd.getItems().add(s);

                    nr = order_id;
                }
            }
        }catch (NumberFormatException nfe) {
            System.out.println("Wrong format for id !!!");
        }

    }

    public void deleteItem(ActionEvent e) throws Exception {

        ArrayList<DetailedOrder> initialData;
        try {
            int order_id = nr;
            if (order_id < 1) throw new NumberFormatException();

            String itemToDelete = chooseItemToDelete.getValue();
            if (itemToDelete == null) throw new NumberFormatException();

            int product_id = db.getProductId(conn, itemToDelete);

            db.deleteOrderProducts(conn, order_id, product_id);

            chooseItemToDelete.valueProperty().setValue(null);
            table.getItems().clear();
            chooseItemToDelete.getItems().clear();
            chooseItemToAdd.getItems().clear();

            initialData = db.readDataDetailedOrders(conn, order_id);
            table.getItems().addAll(initialData);

            ArrayList<String> productNames = db.readNames(conn, "products");
            for (String s : productNames) {
                boolean ok = false;
                for (DetailedOrder item : initialData) {
                    if (Objects.equals(s, item.getProdName())) ok = true;
                }
                if (ok) chooseItemToDelete.getItems().add(s);
                else chooseItemToAdd.getItems().add(s);
            }
        } catch (NumberFormatException nfe) {
            System.out.println("Wrong format for id !!!");
        }
    }

    public void addItem(ActionEvent e) throws Exception {
        ArrayList<DetailedOrder> initialData;
        String quantity = itemQuantityTextField.getText();
        try {
            int order_id = nr;
            if (order_id < 1) throw new NumberFormatException();

            String itemToAdd = chooseItemToAdd.getValue();
            if (itemToAdd == null) throw new NumberFormatException();

            int d = Integer.parseInt(quantity);
            if(d < 1 || d > 500) throw new NumberFormatException();

            int product_id = db.getProductId(conn, itemToAdd);

            db.insertOrderProductsRow(conn, order_id, product_id, d);

            chooseItemToAdd.valueProperty().setValue(null);
            table.getItems().clear();
            chooseItemToDelete.getItems().clear();
            chooseItemToAdd.getItems().clear();

            initialData = db.readDataDetailedOrders(conn, order_id);
            table.getItems().addAll(initialData);

            ArrayList<String> productNames = db.readNames(conn, "products");
            for (String s : productNames) {
                boolean ok = false;
                for (DetailedOrder item : initialData) {
                    if (Objects.equals(s, item.getProdName())) ok = true;
                }
                if (ok) chooseItemToDelete.getItems().add(s);
                else chooseItemToAdd.getItems().add(s);
            }
        } catch (NumberFormatException nfe) {
            System.out.println("Wrong format for id !!!");
        }
    }


    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        productName.setCellValueFactory(new PropertyValueFactory<DetailedOrder, String>("prodName"));
        quantity.setCellValueFactory(new PropertyValueFactory<DetailedOrder, Integer>("prodQuantity"));

        ArrayList<String> customerNames = db.readNames(conn, "customers");
        ArrayList<String> employeeNames = db.readNames(conn, "employees");

        chooseCustomer.getItems().setAll(customerNames);
        chooseEmployee.getItems().setAll(employeeNames);
    }
}
