<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, dao.BookDAO, model.Book, model.User" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    User user = (User) session.getAttribute("user");

    String keyword = request.getParameter("keyword");

    List<Book> books = BookDAO.getAllBooks();
    List<Book> filteredBooks = new ArrayList<>();

    // 🔍 Search Logic
    if (keyword != null && !keyword.trim().isEmpty()) {
        for (Book b : books) {
            if (b.getTitle().toLowerCase().contains(keyword.toLowerCase()) ||
                b.getAuthor().toLowerCase().contains(keyword.toLowerCase()) ||
                b.getCategory().toLowerCase().contains(keyword.toLowerCase())) {
                filteredBooks.add(b);
            }
        }
    } else {
        filteredBooks = books;
    }

    // 🔥 Pagination
    int recordsPerPage = 5;
    int currentPage = 1;

    String pageParam = request.getParameter("page");
    if (pageParam != null) {
        currentPage = Integer.parseInt(pageParam);
    }

    int totalRecords = filteredBooks.size();
    int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);

    int start = (currentPage - 1) * recordsPerPage;
    int end = Math.min(start + recordsPerPage, totalRecords);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Books</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1512820790803-83ca734da794') no-repeat center center/cover;
        }

        .overlay {
            position: fixed;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.65);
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
            background: #0dcaf0;
            color: black;
        }

        .glass {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 20px;
            color: white;
        }

        .form-control {
            border-radius: 25px;
        }

        table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
        }

        .btn {
            border-radius: 25px;
        }
    </style>
</head>

<body>

<div class="overlay"></div>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h4 class="text-white text-center">User</h4>

            <a href="dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
            <a href="search.jsp"><i class="fa fa-search"></i> Search Book</a>
            <a href="add_request.jsp"><i class="fa fa-plus"></i> Add Request</a>
            <a href="my_requests.jsp"><i class="fa fa-list"></i> My Requests</a>
            <a href="chat.jsp"><i class="fa fa-comments"></i> Chat</a>
            <a href="../logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
        </div>

        <!-- Main -->
        <div class="col-md-10 p-4 text-white">

            <h2><i class="fa fa-search"></i> Search Books</h2>
            <hr>

            <!-- Search -->
            <div class="glass mb-4">
                <form method="get">
                    <div class="input-group">
                        <input type="text" name="keyword" class="form-control"
                               placeholder="Search books..."
                               value="<%= (keyword != null) ? keyword : "" %>">

                        <button class="btn btn-info">
                            <i class="fa fa-search"></i>
                        </button>
                    </div>
                </form>
            </div>

            <!-- Table -->
            <div class="glass">

                <table class="table table-bordered mt-3">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Author</th>
                            <th>Category</th>
                            <th>Description</th>
                        </tr>
                    </thead>

                    <tbody>
                        <%
                            if (filteredBooks.isEmpty()) {
                        %>
                        <tr>
                            <td colspan="5" class="text-center">No books found</td>
                        </tr>
                        <%
                            } else {
                                for (int i = start; i < end; i++) {
                                    Book b = filteredBooks.get(i);
                        %>
                        <tr>
                            <td><%= b.getId() %></td>
                            <td><%= b.getTitle() %></td>
                            <td><%= b.getAuthor() %></td>
                            <td><%= b.getCategory() %></td>
                            <td><%= b.getDescription() %></td>
                        </tr>
                        <%
                                }
                            }
                        %>
                    </tbody>

                </table>

                <!-- Pagination -->
                <div class="mt-3 text-center">

                    <% if (currentPage > 1) { %>
                        <a href="search.jsp?page=<%= currentPage - 1 %>&keyword=<%= keyword %>"
                           class="btn btn-light me-2">
                           <i class="fa fa-arrow-left"></i> Previous
                        </a>
                    <% } %>

                    <span>Page <%= currentPage %> of <%= totalPages %></span>

                    <% if (currentPage < totalPages) { %>
                        <a href="search.jsp?page=<%= currentPage + 1 %>&keyword=<%= keyword %>"
                           class="btn btn-light ms-2">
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