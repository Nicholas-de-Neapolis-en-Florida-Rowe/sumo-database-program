import com.datastax.oss.driver.api.core.CqlSession;
import java.net.InetSocketAddress;

public class CassandraConnection {
    private static CqlSession session;
    public static CqlSession getConnection() {
        if (session == null || session.isClosed()) {

            session = CqlSession.builder().addContactPoint(
            new InetSocketAddress("localhost", 9042))
            .withLocalDatacenter("datacenter1")
            .withKeyspace("bouts")
            .build();
        }
        return session;
    }
    public static void closeConnection() {
        if (session != null) {
            session.close();
        }
    }
}