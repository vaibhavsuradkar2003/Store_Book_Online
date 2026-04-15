<%@ page import="model.User, dao.BookDAO, dao.RequestDAO, dao.UserDAO" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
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

    int totalBooks = BookDAO.getAllBooks().size();
    int totalRequests = RequestDAO.getAllRequests().size();
    int totalUsers = UserDAO.getAllUsers().size();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            background: url('https://images.unsplash.com/photo-1519389950473-47ba0277781c') no-repeat center center/cover;
        }

        /* 🔥 Overlay */
        .overlay {
            position: fixed;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
            z-index: -1;
        }

        /* Sidebar */
        .sidebar {
            height: 100vh;
            background: rgba(0,0,0,0.8);
            padding: 20px;
        }

        .sidebar h4 {
            color: #fff;
            text-align: center;
        }

        .sidebar a {
            color: #ddd;
            display: block;
            padding: 12px;
            margin: 8px 0;
            text-decoration: none;
            border-radius: 10px;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background: #ffc107;
            color: black;
        }

        /* Cards */
        .card-custom {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 25px;
            color: white;
            text-align: center;
            transition: 0.3s;
        }

        .card-custom:hover {
            transform: translateY(-5px);
        }

        .main {
            color: white;
        }

        .btn-custom {
            border-radius: 25px;
            font-weight: 500;
        }
    </style>
</head>

<body>

<div class="overlay"></div>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h4>👨‍💼 Admin</h4>

            <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
            <a href="manage_books.jsp"><i class="fa fa-book"></i> Manage Books</a>
            <a href="manage_requests.jsp"><i class="fa fa-list"></i> Requests</a>
            <a href="chat.jsp"><i class="fa fa-comments"></i> Chat</a>
            <a href="../logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
        </div>

        <!-- Main -->
        <div class="col-md-10 p-4 main">

            <h2>Welcome, <%= admin.getName() %> 👋</h2>
            <hr>

            <!-- Stats -->
            <div class="row mt-4">

                <div class="col-md-4">
                    <div class="card-custom">
                        <i class="fa fa-book fa-2x"></i>
                        <h5 class="mt-2">Total Books</h5>
                        <h2><%= totalBooks %></h2>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card-custom">
                        <i class="fa fa-list fa-2x"></i>
                        <h5 class="mt-2">Total Requests</h5>
                        <h2><%= totalRequests %></h2>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card-custom">
                        <i class="fa fa-users fa-2x"></i>
                        <h5 class="mt-2">Total Users</h5>
                        <h2><%= totalUsers %></h2>
                    </div>
                </div>

            </div>

            <!-- Actions -->
            <div class="mt-5">
                <h4>Quick Actions</h4>

                <div class="row mt-3">

                    <div class="col-md-3">
                        <a href="manage_books.jsp" class="btn btn-warning w-100 btn-custom">
                            ➕ Add Book
                        </a>
                    </div>

                    <div class="col-md-3">
                        <a href="manage_requests.jsp" class="btn btn-light w-100 btn-custom">
                            📥 Requests
                        </a>
                    </div>

                    <div class="col-md-3">
                        <a href="chat.jsp" class="btn btn-info w-100 btn-custom">
                            💬 Chat
                        </a>
                    </div>

                    <div class="col-md-3">
                        <a href="../logout" class="btn btn-danger w-100 btn-custom">
                            🚪 Logout
                        </a>
                    </div>

                </div>
            </div>

        </div>

    </div>
</div>

</body>
</html>