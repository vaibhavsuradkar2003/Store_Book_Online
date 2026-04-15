package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.BookRequest;

public class RequestDAO {

    // ➕ ADD NEW REQUEST (User)
    public static boolean addRequest(int userId, String title, String author, String description) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO book_requests(user_id, title, author, description, status) VALUES(?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, userId);
            ps.setString(2, title);
            ps.setString(3, author);
            ps.setString(4, description);
            ps.setString(5, "Pending");

            int row = ps.executeUpdate();
            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // 📄 GET ALL REQUESTS (Admin)
    public static List<BookRequest> getAllRequests() {
        List<BookRequest> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM book_requests ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookRequest br = new BookRequest();

                br.setId(rs.getInt("id"));
                br.setUserId(rs.getInt("user_id"));
                br.setTitle(rs.getString("title"));
                br.setAuthor(rs.getString("author"));
                br.setDescription(rs.getString("description"));
                br.setStatus(rs.getString("status"));

                list.add(br);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 👤 GET REQUESTS BY USER
    public static List<BookRequest> getRequestsByUser(int userId) {
        List<BookRequest> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM book_requests WHERE user_id=? ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookRequest br = new BookRequest();

                br.setId(rs.getInt("id"));
                br.setUserId(rs.getInt("user_id"));
                br.setTitle(rs.getString("title"));
                br.setAuthor(rs.getString("author"));
                br.setDescription(rs.getString("description"));
                br.setStatus(rs.getString("status"));

                list.add(br);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ APPROVE REQUEST
    public static boolean approveRequest(int id) {
        return updateStatus(id, "Approved");
    }

    // ❌ REJECT REQUEST
    public static boolean rejectRequest(int id) {
        return updateStatus(id, "Rejected");
    }

    // 🔄 UPDATE STATUS (COMMON METHOD)
    private static boolean updateStatus(int id, String statusValue) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String query = "UPDATE book_requests SET status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, statusValue);
            ps.setInt(2, id);

            int row = ps.executeUpdate();
            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}