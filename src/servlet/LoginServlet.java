package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import dao.UserDAO;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 👉 Handle Login (POST)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 📥 Get form data
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 🔍 Validate user
        User user = UserDAO.login(email, password);

        if (user != null) {

            // ✅ Create session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // 🔐 Role-based redirect
            if ("admin".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/admin_dashboard.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp");
            }

        } else {
            // ❌ Invalid login
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=invalid");
        }
    }

    // 👉 Handle GET request (redirect safely)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}