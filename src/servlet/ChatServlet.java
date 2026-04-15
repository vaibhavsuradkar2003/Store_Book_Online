package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import dao.MessageDAO;
import model.User;

@WebServlet("/sendMessage")
public class ChatServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 📤 HANDLE SEND MESSAGE
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Get logged-in user from session
        HttpSession session = request.getSession();
        User sender = (User) session.getAttribute("user");

        if (sender == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int senderId = sender.getId();

        // 📥 Get receiver + message
        int receiverId = Integer.parseInt(request.getParameter("receiverId"));
        String message = request.getParameter("message");

        // 💬 Save message
        MessageDAO.sendMessage(senderId, receiverId, message);

        // 🔁 Redirect back to chat page
        if ("admin".equals(sender.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/chat.jsp?userId=" + receiverId);
        } else {
            // assume admin id = 1
            response.sendRedirect(request.getContextPath() + "/user/chat.jsp");
        }
    }

    // 🔄 HANDLE GET (redirect to chat page safely)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}