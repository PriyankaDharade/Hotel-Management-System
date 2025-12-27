package h1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB {

    static String URL = "localhost:1527";
    static String DATABASE_NAME = "hms-project";
    static String USERNAME = "root";
    static String PASSWORD = "root"; // I have no password.

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            con = DriverManager.getConnection("jdbc:derby://" + URL + "/" + DATABASE_NAME, USERNAME, PASSWORD);
        } catch (Exception e) {
            System.out.println(e);
            e.printStackTrace();
        }
        return con;
    }
}
