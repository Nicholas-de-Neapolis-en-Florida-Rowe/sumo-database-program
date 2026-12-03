import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.datastax.oss.driver.api.core.CqlSession;


public class Queries {
    public static ArrayList<Object[]> getGeneralInfo(String name) throws SQLException {
            ArrayList<Object[]> results = new ArrayList<>();
            String sql = """
    SELECT
        r.rikishi_id,
        rom.hepburn,
        r.current_rank,
        r.heya,
        r.shusshin,
        r.birth_date,
        r.hatsu,
        r.height_weight,
        (
            SELECT string_agg(h.history_line, E'\\n'
                              ORDER BY h.history_line)
            FROM (
                SELECT concat(
                    to_char(
                        to_date(b.basho_date::text, 'YYYYMM'),
                        'YYYY-MM'
                    ),
                    ' | ',
                    b.rank,
                    ' | ',
                    b.result,
                    b.achievements,
                    ' | ',
                    b.shikona
                ) AS history_line
                FROM basho b
                WHERE b.rikishi_id = r.rikishi_id
            ) h
        ) AS history
    FROM rikishi r
    JOIN romanization rom
        ON r.rikishi_id = rom.rikishi_id
    WHERE rom.naive_hepburn ILIKE ?
        OR rom.hepburn ILIKE ?
        OR rom.waapuro ILIKE ?
    ORDER BY r.rikishi_id
    """;
            try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

                stmt.setString(1,name+"%");
                stmt.setString(2,name+"%");
                stmt.setString(3, name+"%");

                ResultSet rs = stmt.executeQuery();

                while (rs.next()) {
                    results.add(new Object[]{
                        rs.getInt("rikishi_id"),
                        rs.getString("hepburn"),
                        rs.getString("current_rank"),
                        rs.getString("heya"),
                        rs.getString("shusshin"),
                        rs.getObject("birth_date"),
                        rs.getObject("hatsu"),
                        rs.getObject("height_weight"),
                        rs.getString("history")
                    });
                }
            }

            return results;
        }
    public static ArrayList<Object[]> getAchievements(String basho) throws SQLException{
        ArrayList<Object[]> results=new ArrayList<>();
        String sql="""
        SELECT a.achievement_type, rom.hepburn
        FROM achievements a
        JOIN romanization rom
            ON a.rikishi_id = rom.rikishi_id
        WHERE a.basho_date = ?
        ORDER BY a.achievement_type
        """;
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1,Integer.parseInt(basho));
                ResultSet rs = stmt.executeQuery();
                while (rs.next()) {
                    results.add(new Object[]{
                        rs.getString("achievement_type"),
                        rs.getString("hepburn"),
                    });
                }
            }
        return results;
    }

    public static ArrayList<Integer> getRikishiId(String name) throws SQLException {
        ArrayList<Integer> ids = new ArrayList<>();
        String sql = """
        SELECT rom.rikishi_id
        FROM romanization rom
        WHERE rom.naive_hepburn ILIKE ?
            OR rom.hepburn ILIKE ?
            OR rom.waapuro ILIKE ?
        """;
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1,"%"+name+"%");
        stmt.setString(2,"%"+name+"%");
        stmt.setString(3,"%"+name+"%");
        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            ids.add(rs.getInt("rikishi_id"));
        }
    }
    return ids;
    }
    public static ArrayList<Object[]> getBoutsPerRikishi(String name)
        throws SQLException {
    ArrayList<Object[]> results = new ArrayList<>();
    ArrayList<Integer> ids = getRikishiId(name);
    CqlSession session = CassandraConnection.getConnection();
    String cql = """
        SELECT *
        FROM bouts_by_rikishi
        WHERE r1_id = ?
        """;
        var stmt = session.prepare(cql);
    for (Integer id : ids) {
        var rs = session.execute(stmt.bind(id));
        for (var row : rs) {
            results.add(new Object[]{
            row.getObject("basho"),
            row.getObject("day"),
            row.getString("r2_shikona"),
            row.getObject("r1_win"),
            row.getString("r1_record"),
            row.getString("kimarite")
        });
    }
        }
    return results;
    }

    
    public static ArrayList<Object[]> getBoutsPerBasho(
        String basho, String day) {
    ArrayList<Object[]> results = new ArrayList<>();
    CqlSession session = CassandraConnection.getConnection();
    String cql;
    if (day.isEmpty()) {
        cql = """
            SELECT *
            FROM bouts_by_basho
            WHERE basho = ?
            """;
    } else {
        cql = """
            SELECT *
            FROM bouts_by_basho
            WHERE basho = ?
                AND day = ?
            """;
    }
    var stmt = session.prepare(cql);
    var rs = day.isEmpty()
        ? session.execute(stmt.bind(Integer.parseInt(basho)))
        : session.execute(stmt.bind(
            Integer.parseInt(basho),
            Integer.parseInt(day)
    ));
    for (var row : rs) {
        results.add(new Object[]{
            row.getObject("day"),
            row.getString("r1_shikona"),
            row.getString("r2_shikona"),
            row.getObject("r1_win"),
            row.getString("r1_record"),
            row.getString("kimarite")
        });
    }
    return results;
    }

}
    


