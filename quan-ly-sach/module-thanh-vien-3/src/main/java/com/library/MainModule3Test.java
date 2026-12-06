package com.library;

import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.control.Tab;
import javafx.scene.control.TabPane;
import javafx.stage.Stage;

public class MainModule3Test extends Application {

    @Override
    public void start(Stage stage) throws Exception {
        TabPane tabPane = new TabPane();
        tabPane.setTabClosingPolicy(TabPane.TabClosingPolicy.UNAVAILABLE);

        Tab tabSach = new Tab("Quản lý Sách",
            FXMLLoader.load(getClass().getResource("/com/library/view/QuanLySach.fxml")));
        Tab tabTheLoai = new Tab("Quản lý Thể loại",
            FXMLLoader.load(getClass().getResource("/com/library/view/QuanLyTheLoai.fxml")));

        tabPane.getTabs().addAll(tabSach, tabTheLoai);

        Scene scene = new Scene(tabPane, 1200, 720);
        stage.setTitle("Test Độc Lập - Module Quản Lý Sách (Thành viên 3)");
        stage.setScene(scene);
        stage.show();
    }

    public static void main(String[] args) {
        launch(args);
    }
}
