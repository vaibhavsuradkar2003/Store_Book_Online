package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import dao.BookDAO;
import model.Book;

@WebServlet("/book")
public class BookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 👉 Handle POST requests (Add / Update)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ➕ ADD BOOK
        if ("add".equals(action)) {

            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String category = request.getParameter("category");
            String description = request.getParameter("description");

            Book book = new Book();
            book.setTitle(title);
            book.setAuthor(author);
            book.setCategory(category);
            book.setDescription(description);

            BookDAO.addBook(book);

            response.sendRedirect(request.getContextPath() + "/admin/manage_books.jsp");
        }

        // 🔄 UPDATE BOOK
        else if ("update".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String category = request.getParameter("category");
            String description = request.getParameter("description");

            Book book = new Book();
            book.setId(id);
            book.setTitle(title);
            book.setAuthor(author);
            book.setCategory(category);
            book.setDescription(description);

            BookDAO.updateBook(book);

            response.sendRedirect(request.getContextPath() + "/admin/manage_books.jsp");
        }
    }

    // 👉 Handle GET requests (Delete)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ❌ DELETE BOOK
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));

            BookDAO.deleteBook(id);

            response.sendRedirect(request.getContextPath() + "/admin/manage_books.jsp");
        }
    }
}