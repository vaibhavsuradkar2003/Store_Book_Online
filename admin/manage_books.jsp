<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, dao.BookDAO, model.Book, model.User" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    User admin = (User) session.getAttribute("user");
    if (!"admin".equals(admin.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    List<Book> books = BookDAO.getAllBooks();

    // 🔥 Pagination Logic
    int recordsPerPage = 5;
    int currentPage = 1;

    String pageParam = request.getParameter("page");
    if (pageParam != null) {
        currentPage = Integer.parseInt(pageParam);
    }

    int totalRecords = books.size();
    int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);

    int start = (currentPage - 1) * recordsPerPage;
    int end = Math.min(start + recordsPerPage, totalRecords);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Books</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1495446815901-a7297e633e8d') no-repeat center center/cover;
        }

        .overlay {
            position: fixed;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.7);
            z-index: -1;
        }

        .sidebar {
            height: 100vh;
            background: rgba(0,0,0,0.85);
            padding: 20px;
        }

        .sidebar a {
            color: #ddd;
            display: block;
            padding: 10px;
            margin: 8px 0;
            text-decoration: none;
            border-radius: 10px;
        }

        .sidebar a:hover {
            background: #ffc107;
            color: black;
        }

        .glass {
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 25px;
            color: white;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
        }

        .form-control {
            border-radius: 25px;
            border: none;
            padding: 10px;
        }

        .table {
            border-radius: 15px;
            overflow: hidden;
        }

        .table thead {
            background: #111;
            color: white;
        }

        .table tbody tr:hover {
            background: #f1f1f1;
        }

        .btn {
            border-radius: 25px;
        }

        .add-btn {
            border-radius: 50%;
            width: 45px;
            height: 45px;
        }
    </style>
</head>

<body>

<div class="overlay"></div>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h4 class="text-white text-center">Admin</h4>

            <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
            <a href="manage_books.jsp"><i class="fa fa-book"></i> Manage Books</a>
            <a href="manage_requests.jsp"><i class="fa fa-list"></i> Requests</a>
            <a href="chat.jsp"><i class="fa fa-comments"></i> Chat</a>
            <a href="../logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
        </div>

        <!-- Main -->
        <div class="col-md-10 p-4 text-white">

            <h2><i class="fa fa-book"></i> Manage Books</h2>
            <hr>

            <!-- Add Book -->
            <div class="glass mb-4">
                <h5><i class="fa fa-plus"></i> Add New Book</h5>

                <form action="<%= request.getContextPath() %>/book" method="post">
                    <input type="hidden" name="action" value="add">

                    <div class="row mt-3 g-3">

                        <div class="col-md-3">
                            <input type="text" name="title" class="form-control" placeholder="Title" required>
                        </div>

                        <div class="col-md-3">
                            <input type="text" name="author" class="form-control" placeholder="Author" required>
                        </div>

                        <div class="col-md-2">
                            <input type="text" name="category" class="form-control" placeholder="Category" required>
                        </div>

                        <div class="col-md-3">
                            <input type="text" name="description" class="form-control" placeholder="Description">
                        </div>

                        <div class="col-md-1 text-center">
                            <button class="btn btn-warning add-btn">
                                <i class="fa fa-plus"></i>
                            </button>
                        </div>

                    </div>
                </form>
            </div>

            <!-- Table -->
            <div class="glass">

                <h5><i class="fa fa-list"></i> All Books</h5>

                <table class="table table-bordered mt-3">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Author</th>
                            <th>Category</th>
                            <th>Description</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>
                        <%
                            for (int i = start; i < end; i++) {
                                Book b = books.get(i);
                        %>
                        <tr>
                            <td><%= b.getId() %></td>
                            <td><%= b.getTitle() %></td>
                            <td><%= b.getAuthor() %></td>
                            <td><%= b.getCategory() %></td>
                            <td><%= b.getDescription() %></td>
                            <td>
                                <a href="<%= request.getContextPath() %>/book?action=delete&id=<%= b.getId() %>"
                                   class="btn btn-danger"
                                   onclick="return confirm('Delete this book?')">
                                   <i class="fa fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>

                <!-- Pagination -->
                <div class="mt-3 text-center">

                    <% if (currentPage > 1) { %>
                        <a href="manage_books.jsp?page=<%= currentPage - 1 %>" class="btn btn-light me-2">
                            <i class="fa fa-arrow-left"></i> Previous
                        </a>
                    <% } %>

                    <span>Page <%= currentPage %> of <%= totalPages %></span>

                    <% if (currentPage < totalPages) { %>
                        <a href="manage_books.jsp?page=<%= currentPage + 1 %>" class="btn btn-light ms-2">
                            Next <i class="fa fa-arrow-right"></i>
                        </a>
                    <% } %>

                </div>

            </div>

        </div>

    </div>
</div>

</body>
</html>