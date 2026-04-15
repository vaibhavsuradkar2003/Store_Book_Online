<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, dao.RequestDAO, model.BookRequest, model.User" %>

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

    List<BookRequest> requests = RequestDAO.getAllRequests();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Requests</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1524995997946-a1c2e315a42f') no-repeat center center/cover;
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
            background: #ffc107;
            color: black;
        }

        .card-glass {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 20px;
            color: white;
        }

        table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
        }

        .badge {
            padding: 6px 12px;
            font-size: 14px;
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

            <h2><i class="fa fa-list"></i> Manage Book Requests</h2>
            <hr>

            <div class="card-glass">

                <table class="table table-bordered mt-3">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>User ID</th>
                            <th>Title</th>
                            <th>Author</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>
                        <%
                            for (BookRequest r : requests) {
                        %>
                        <tr>
                            <td><%= r.getId() %></td>
                            <td><%= r.getUserId() %></td>
                            <td><%= r.getTitle() %></td>
                            <td><%= r.getAuthor() %></td>
                            <td><%= r.getDescription() %></td>

                            <!-- Status -->
                            <td>
                                <%
                                    String status = r.getStatus();
                                    if ("Pending".equals(status)) {
                                %>
                                    <span class="badge bg-warning text-dark">Pending</span>
                                <%
                                    } else if ("Approved".equals(status)) {
                                %>
                                    <span class="badge bg-success">Approved</span>
                                <%
                                    } else {
                                %>
                                    <span class="badge bg-danger">Rejected</span>
                                <%
                                    }
                                %>
                            </td>

                            <!-- Actions -->
                            <td>
                                <%
                                    if ("Pending".equals(r.getStatus())) {
                                %>
                                    <a href="<%= request.getContextPath() %>/request?action=approve&id=<%= r.getId() %>"
                                       class="btn btn-success btn-sm">
                                       <i class="fa fa-check"></i>
                                    </a>

                                    <a href="<%= request.getContextPath() %>/request?action=reject&id=<%= r.getId() %>"
                                       class="btn btn-danger btn-sm">
                                       <i class="fa fa-times"></i>
                                    </a>
                                <%
                                    } else {
                                %>
                                    <span class="text-muted">No Action</span>
                                <%
                                    }
                                %>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>

                </table>

            </div>

        </div>

    </div>
</div>

</body>
</html>