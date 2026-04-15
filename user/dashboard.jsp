<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.User" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    User user = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>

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
            background: #0dcaf0;
            color: black;
        }

        .card-glass {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 25px;
            color: white;
            text-align: center;
            transition: 0.3s;
        }

        .card-glass:hover {
            transform: translateY(-5px);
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

            <h2>Welcome, <%= user.getName() %> 👋</h2>
            <hr>

            <!-- Feature Cards -->
            <div class="row mt-4">

                <div class="col-md-3">
                    <div class="card-glass">
                        <i class="fa fa-search fa-2x"></i>
                        <h5 class="mt-2">Search Books</h5>
                        <a href="search.jsp" class="btn btn-light btn-sm mt-2">Open</a>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="card-glass">
                        <i class="fa fa-plus fa-2x"></i>
                        <h5 class="mt-2">Add Request</h5>
                        <a href="add_request.jsp" class="btn btn-warning btn-sm mt-2">Open</a>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="card-glass">
                        <i class="fa fa-list fa-2x"></i>
                        <h5 class="mt-2">My Requests</h5>
                        <a href="my_requests.jsp" class="btn btn-info btn-sm mt-2">Open</a>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="card-glass">
                        <i class="fa fa-comments fa-2x"></i>
                        <h5 class="mt-2">Chat</h5>
                        <a href="chat.jsp" class="btn btn-success btn-sm mt-2">Open</a>
                    </div>
                </div>

            </div>

            <!-- Info -->
            <div class="mt-5">
                <div class="card-glass text-start">
                    <h4><i class="fa fa-book"></i> Book Request System</h4>
                    <p class="mt-2">
                        You can search books, request unavailable books, and chat with admin.
                        Track your requests easily in real-time.
                    </p>
                </div>
            </div>

        </div>

    </div>
</div>

</body>
</html>