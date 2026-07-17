<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Options</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<%
    String option = request.getParameter("option");
	session.setAttribute("option", option);
	Integer id = (Integer) session.getAttribute("id"); 
%>
<nav class="navbar navbar-dark bg-dark sticky-top">
		<div class="container-fluid">

			<a class="navbar-brand" href="index.jsp"> Product Inventory
				System </a>

		</div>
	</nav>
<div class="card mx-auto mt-4" style="width:600px">
  <div class="card-header text-center">
    Update <%= option %>
  </div>
  <div class="card-body">
    <form action="updateProduct" method="post">

      <% if("Name".equals(option)){ %>
        <label class="form-label">New Name:</label>
        <input type="text" class="form-control" name="name" required>
      <% } else if("Brand".equals(option)){ %>
        <label class="form-label">New Brand:</label>
        <input type="text" class="form-control" name="brand" required>
      <% } else if("Price".equals(option)){ %>
        <label class="form-label">New Price:</label>
        <input type="number" step="0.01" class="form-control" name="price" required>
      <% } %>

      <br>
      <button type="submit" class="btn btn-primary">Update</button>
    </form>
  </div>
</div>
</body>
</html>
