module com.example.bakerygui {
    requires javafx.controls;
    requires javafx.fxml;
    requires java.sql;


    opens com.example.bakerygui to javafx.fxml;
    exports com.example.bakerygui;
}