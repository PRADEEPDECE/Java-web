package dao;

import model.TypingResult;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ResultDAO {
    public static boolean saveResult(TypingResult r) {
        String sql = "INSERT INTO typing_results (user_id, wpm, accuracy, errors) VALUES (?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, r.getUserId());
            ps.setInt(2, r.getWpm());
            ps.setDouble(3, r.getAccuracy());
            ps.setInt(4, r.getErrors());
            int ok = ps.executeUpdate();
            if (ok == 1) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) r.setId(keys.getInt(1));
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public static List<TypingResult> getResultsByUser(int userId) {
        List<TypingResult> list = new ArrayList<>();
        String sql = "SELECT id, user_id, wpm, accuracy, errors, test_date FROM typing_results WHERE user_id = ? ORDER BY test_date";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TypingResult r = new TypingResult();
                r.setId(rs.getInt("id"));
                r.setUserId(rs.getInt("user_id"));
                r.setWpm(rs.getInt("wpm"));
                r.setAccuracy(rs.getDouble("accuracy"));
                r.setErrors(rs.getInt("errors"));
                r.setTestDate(rs.getTimestamp("test_date"));
                list.add(r);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
