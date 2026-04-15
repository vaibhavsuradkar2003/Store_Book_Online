package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 👉 Handle Logout
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Get current session
        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate(); // ❌ destroy session
        }

        // 🔁 Redirect to login page
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    // 👉 Optional: Handle POST (same as GET)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}