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
import java.util.Arrays;
import java.util.ResourceBundle;

public class SceneDetailedOrderController implements Initializable {

    @FXML
    private TextField detailedOrderTextField;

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

    @FXML
    public void submit(ActionEvent e) throws Exception{
        String fieldInput = detailedOrderTextField.getText();

        try{
            int order_id = Integer.parseInt(fieldInput);
            if(order_id < 1) throw new NumberFormatException();
            else{
                table.getItems().clear();
                ArrayList<DetailedOrder> initialData = db.readDataDetailedOrders(conn, order_id);
                table.getItems().addAll(initialData);
            }
        }catch (NumberFormatException nfe) {
            System.out.println("Wrong format for id !!!");
        }

    }

    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        productName.setCellValueFactory(new PropertyValueFactory<DetailedOrder, String>("prodName"));
        quantity.setCellValueFactory(new PropertyValueFactory<DetailedOrder, Integer>("prodQuantity"));
    }
}
