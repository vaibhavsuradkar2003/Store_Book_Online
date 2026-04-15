package model;

import java.sql.Timestamp;

public class Message {

    private int id;
    private int senderId;
    private int receiverId;
    private String message;
    private Timestamp timestamp;

    // 👉 Default Constructor
    public Message() {
    }

    // 👉 Parameterized Constructor (Optional)
    public Message(int id, int senderId, int receiverId, String message, Timestamp timestamp) {
        this.id = id;
        this.senderId = senderId;
        this.receiverId = receiverId;
        this.message = message;
        this.timestamp = timestamp;
    }

    // 👉 ID
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // 👉 Sender ID
    public int getSenderId() {
        return senderId;
    }

    public void setSenderId(int senderId) {
        this.senderId = senderId;
    }

    // 👉 Receiver ID
    public int getReceiverId() {
        return receiverId;
    }

    public void setReceiverId(int receiverId) {
        this.receiverId = receiverId;
    }

    // 👉 Message Content
    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    // 👉 Timestamp
    public Timestamp getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Timestamp timestamp) {
        this.timestamp = timestamp;
    }
}