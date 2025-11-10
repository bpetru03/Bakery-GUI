package com.example.bakerygui;

import javafx.collections.ObservableList;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.fxml.Initializable;
import javafx.scene.Node;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.ChoiceBox;
import javafx.scene.control.DatePicker;
import javafx.scene.control.ListView;
import javafx.scene.control.TextField;
import javafx.stage.Stage;

import java.io.IOException;
import java.net.URL;
import java.sql.Connection;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.InputMismatchException;
import java.util.ResourceBundle;

public class SceneCreateOrderController implements Initializable {

    @FXML
    private ChoiceBox<String> chooseCustomer;

    @FXML
    private ChoiceBox<String> chooseEmployee;

    @FXML
    private ChoiceBox<String> chooseItem;

    @FXML
    private ListView<String> itemList;

    @FXML
    private DatePicker orderDatePicker;

    @FXML
    private ListView<Integer> quantityList;

    @FXML
    private TextField quantityTextField;


    DbFunctions db = new DbFunctions();
    Connection conn = db.connectToDb();

    public void back(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("Scene1.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
    }

    public void addItem(ActionEvent e) throws Exception{
        String quantity = quantityTextField.getText();

        try {
            int d = Integer.parseInt(quantity);
            if(d < 1 || d > 500) throw new NumberFormatException();
            else {
                String product = chooseItem.getValue();
                ObservableList<String> auxList = itemList.getItems();
                if(!auxList.contains(product)){
                    itemList.getItems().add(product);
                    quantityList.getItems().add(d);
                }

                //db.insertRow(conn, String.format("%sGrades", discipline), d, date);
            }

        } catch (NumberFormatException nfe) {
            System.out.println("Unaccepted input!!!");
        }
    }

    public void submitOrder(ActionEvent e) throws Exception{
        LocalDate date = orderDatePicker.getValue();
        String employee = chooseEmployee.getValue();
        String customer = chooseCustomer.getValue();

        try {
            //long timestampDate = 1623307684L;
            //Instant instant = Instant.ofEpochSecond(timestampDate);

            LocalDate today = LocalDate.now(ZoneId.systemDefault());
            if (date.isBefore(today)) throw new NumberFormatException();

            ObservableList<String> auxItemList = itemList.getItems();
            ObservableList<Integer> auxQuantityList = quantityList.getItems();

            if(auxItemList.isEmpty()) throw new RuntimeException();


            double totalValue = 0;
            for(int i = 0; i<auxItemList.size(); i++){
                String pr = auxItemList.get(i);
                double q = auxQuantityList.get(i);

                totalValue += db.getProductValue(conn, pr) * q;
            }

            int employee_id = db.getEmployeeId(conn, employee);
            int customer_id = db.getCustomerId(conn, customer);
            String newDate = date.toString();

            db.insertOrderRow(conn ,customer_id, employee_id, totalValue, newDate);

            int newOrderId = db.getHighestOrderId(conn);

            for(int i = 0; i<auxItemList.size(); i++){
                String pr = auxItemList.get(i);
                int q = auxQuantityList.get(i);

                int product_id = db.getProductId(conn, pr);
                db.insertOrderProductsRow(conn, newOrderId, product_id, q);
            }

            itemList.getItems().clear();
            quantityList.getItems().clear();
            orderDatePicker.valueProperty().set(null);
            chooseCustomer.valueProperty().set(null);
            chooseEmployee.valueProperty().set(null);
            chooseItem.valueProperty().set(null);
            quantityTextField.clear();


        } catch (NumberFormatException nfe) {
            System.out.println("Date not accepted !!!");
        } catch (RuntimeException nfe){
            System.out.println("List cannot be empty !!!");
        }
    }

    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        ArrayList<String> customerNames = db.readNames(conn, "customers");
        ArrayList<String> productNames = db.readNames(conn, "products");
        ArrayList<String> employeeNames = db.readNames(conn, "employees");
        chooseCustomer.getItems().setAll(customerNames);
        chooseEmployee.getItems().setAll(employeeNames);
        chooseItem.getItems().setAll(productNames);
    }
}
