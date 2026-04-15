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
    <title>Add Request</title>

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
            padding: 25px;
            color: white;
        }

        .form-control {
            border-radius: 12px;
        }

        textarea {
            resize: none;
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

            <h2><i class="fa fa-plus"></i> Request a Book</h2>
            <hr>

            <div class="glass">

                <form action="<%= request.getContextPath() %>/request" method="post">

                    <!-- Title -->
                    <div class="mb-3">
                        <label>Book Title</label>
                        <input type="text" name="title" class="form-control"
                               placeholder="Enter book title" required>
                    </div>

                    <!-- Author -->
                    <div class="mb-3">
                        <label>Author</label>
                        <input type="text" name="author" class="form-control"
                               placeholder="Enter author name" required>
                    </div>

                    <!-- Description -->
                    <div class="mb-3">
                        <label>Description</label>
                        <textarea name="description" class="form-control" rows="4"
                                  placeholder="Why do you need this book?"></textarea>
                    </div>

                    <!-- Button -->
                    <button type="submit" class="btn btn-info w-100">
                        <i class="fa fa-paper-plane"></i> Submit Request
                    </button>

                </form>

            </div>

        </div>

    </div>
</div>

</body>
</html>