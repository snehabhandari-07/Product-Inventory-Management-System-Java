<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HomePage</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
    rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
    <%
      ResultSet result = (ResultSet)session.getAttribute("ResultSet");
    %>
    <nav class="navbar navbar-dark bg-dark sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
        </div>
    </nav>

    <div class="container mt-4">
        <h3 class="text-center">Product List</h3>
        <%
            if(result != null){
        %>
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Brand</th>
                    <th>Price</th>
                </tr>
            </thead>
            <tbody>
                <%
                    while(result.next()){
                %>
                <tr>
                    <td><%= result.getInt("id") %></td>
                    <td><%= result.getString("name") %></td>
                    <td><%= result.getString("brand") %></td>
                    <td><%= result.getDouble("price") %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
        <%
            } else {
        %>
        <div class="alert alert-warning text-center">No products found.</div>
        <%
            }
        %>
    </div>
</body>
</html>
