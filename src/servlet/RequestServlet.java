package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import dao.RequestDAO;
import model.User;

@WebServlet("/request")
public class RequestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 👉 HANDLE POST (Add Request)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Get logged-in user
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // 📥 Get form data
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String description = request.getParameter("description");

        // 💾 Save request
        RequestDAO.addRequest(user.getId(), title, author, description);

        // 🔁 Redirect to user requests page
        response.sendRedirect(request.getContextPath() + "/user/my_requests.jsp");
    }

    // 👉 HANDLE GET (Approve / Reject)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int id = Integer.parseInt(request.getParameter("id"));

        // ✅ APPROVE
        if ("approve".equals(action)) {
            RequestDAO.approveRequest(id);
        }

        // ❌ REJECT
        else if ("reject".equals(action)) {
            RequestDAO.rejectRequest(id);
        }

        // 🔁 Redirect to admin page
        response.sendRedirect(request.getContextPath() + "/admin/manage_requests.jsp");
    }
}