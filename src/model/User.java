package model;

public class User {

    private int id;
    private String name;
    private String email;
    private String password;
    private String role;

    // 👉 Getter & Setter for ID
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // 👉 Name
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    // 👉 Email
    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // 👉 Password
    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    // 🔥 VERY IMPORTANT (THIS FIXES YOUR ERROR)
    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }
}