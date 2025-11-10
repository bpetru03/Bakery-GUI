package com.example.bakerygui;

import javafx.collections.ObservableList;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.fxml.Initializable;
import javafx.scene.Node;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.TextField;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;

import java.io.IOException;
import java.net.URL;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.ResourceBundle;

public class SceneDeleteOrderController implements Initializable {

    @FXML
    private TextField idToDeleteTextField;

    @FXML
    private TableColumn<Order, String> customer;

    @FXML
    private TableColumn<Order, String> employee;

    @FXML
    private TableColumn<Order, String> orderDate;

    @FXML
    private TableColumn<Order, Integer> orderId;

    @FXML
    private TableColumn<Order, Double> orderValue;

    @FXML
    private TableView<Order> table;

    DbFunctions db = new DbFunctions();
    Connection conn = db.connectToDb();

    public void back(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("Scene1.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
    }

    public void deleteOrder(ActionEvent e) throws Exception{
        String id = idToDeleteTextField.getText();

        try {
            int d = Integer.parseInt(id);
            if(d < 1 || d > 500) throw new NumberFormatException();

            db.deleteOrderById(conn, d);

            ArrayList<Order> updatedData = db.readDataOrders(conn);
            table.getItems().clear();
            table.getItems().addAll(updatedData);

        } catch (NumberFormatException nfe) {
            System.out.println("Unaccepted input!!!");
        }
    }

    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        customer.setCellValueFactory(new PropertyValueFactory<Order, String>("customer"));
        employee.setCellValueFactory(new PropertyValueFactory<Order, String>("employee"));
        orderDate.setCellValueFactory(new PropertyValueFactory<Order, String>("orderDate"));
        orderId.setCellValueFactory(new PropertyValueFactory<Order, Integer>("orderId"));
        orderValue.setCellValueFactory(new PropertyValueFactory<Order, Double>("orderValue"));

        ArrayList<Order> initialData = db.readDataOrders(conn);

        table.getItems().addAll(initialData);
    }
}
