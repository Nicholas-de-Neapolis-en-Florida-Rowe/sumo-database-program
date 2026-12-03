import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    public static Connection getConnection() throws SQLException{
        return DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/sumodb",
        "postgres",
        System.getenv("POSTGRES_PASSWORD")
        );
    }
}
