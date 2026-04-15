package model;

public class BookRequest {

    private int id;
    private int userId;
    private String title;
    private String author;
    private String description;
    private String status;

    // 👉 Default Constructor
    public BookRequest() {
    }

    // 👉 Parameterized Constructor (Optional)
    public BookRequest(int id, int userId, String title, String author, String description, String status) {
        this.id = id;
        this.userId = userId;
        this.title = title;
        this.author = author;
        this.description = description;
        this.status = status;
    }

    // 👉 ID
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // 👉 User ID
    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    // 👉 Book Title
    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    // 👉 Author
    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    // 👉 Description
    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    // 👉 Status (Pending / Approved / Rejected)
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}