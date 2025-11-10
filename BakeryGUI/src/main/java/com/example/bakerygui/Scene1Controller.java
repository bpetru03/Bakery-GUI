package com.example.bakerygui;

import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.fxml.Initializable;
import javafx.scene.Node;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;

import java.io.IOException;
import java.net.URL;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.ResourceBundle;

public class Scene1Controller implements Initializable {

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

    public void goDetailedOrder(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("SceneDetailedOrder.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
    }

    public void goCreateOrder(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("SceneCreateOrder.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
    }

    public void goEditOrder(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("SceneEditOrder.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
    }

    public void goDeleteOrder(ActionEvent event) throws IOException {
        Parent root = FXMLLoader.load(getClass().getResource("SceneDeleteOrder.fxml"));
        Stage stage = (Stage)((Node)event.getSource()).getScene().getWindow();
        Scene scene = new Scene(root);
        stage.setScene(scene);
        stage.show();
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
