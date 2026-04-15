package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import dao.UserDAO;
import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 👉 Handle Registration
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 📥 Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // 🔐 Validate password match
        if (!password.equals(confirmPassword)) {
            response.sendRedirect(request.getContextPath() + "/register.jsp?msg=error");
            return;
        }

        // 🔒 Force role = user (NO ADMIN REGISTRATION)
        String role = "user";

        // 🧠 Create user object
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        // 💾 Save to DB
        boolean status = UserDAO.register(user);

        if (status) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?msg=success");
        } else {
            response.sendRedirect(request.getContextPath() + "/register.jsp?msg=error");
        }
    }

    // 👉 Handle GET (redirect safely)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(request.getContextPath() + "/register.jsp");
    }
}