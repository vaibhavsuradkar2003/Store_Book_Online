package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Message;

public class MessageDAO {

    // 📤 SEND MESSAGE
    public static boolean sendMessage(int senderId, int receiverId, String message) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO messages(sender_id, receiver_id, message) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);
            ps.setString(3, message);

            int row = ps.executeUpdate();
            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // 📥 GET ALL MESSAGES BETWEEN TWO USERS
    public static List<Message> getMessages(int user1, int user2) {
        List<Message> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM messages WHERE " +
                    "(sender_id=? AND receiver_id=?) OR (sender_id=? AND receiver_id=?) " +
                    "ORDER BY timestamp ASC";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, user1);
            ps.setInt(2, user2);
            ps.setInt(3, user2);
            ps.setInt(4, user1);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Message m = new Message();

                m.setId(rs.getInt("id"));
                m.setSenderId(rs.getInt("sender_id"));
                m.setReceiverId(rs.getInt("receiver_id"));
                m.setMessage(rs.getString("message"));
                m.setTimestamp(rs.getTimestamp("timestamp"));

                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 📬 GET MESSAGES BY RECEIVER (Optional for Admin)
    public static List<Message> getMessagesByReceiver(int receiverId) {
        List<Message> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM messages WHERE receiver_id=? ORDER BY timestamp DESC";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, receiverId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Message m = new Message();

                m.setId(rs.getInt("id"));
                m.setSenderId(rs.getInt("sender_id"));
                m.setReceiverId(rs.getInt("receiver_id"));
                m.setMessage(rs.getString("message"));
                m.setTimestamp(rs.getTimestamp("timestamp"));

                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}