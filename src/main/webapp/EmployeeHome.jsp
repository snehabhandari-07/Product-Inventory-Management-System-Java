<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EmployeeHomePage</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
	<%
	HttpSession session1 = request.getSession();
	String username = (String) session1.getAttribute("username");
	String password = (String) session1.getAttribute("password");
	%>
	<%
	if (username != null && password != null) {
	%>
	<nav class="navbar navbar-dark bg-dark sticky-top">
		<div class="container-fluid">

			<a class="navbar-brand" href="index.jsp"> Product Inventory
				System </a>

			<div class="dropdown">
				<button class="btn btn-secondary dropdown-toggle" type="button"
					data-bs-toggle="dropdown">My Profile</button>

				<ul class="dropdown-menu dropdown-menu-end">
					<li><a class="dropdown-item" href="#">Profile</a></li>
					<li><a class="dropdown-item" href="#">Settings</a></li>
					<li><hr class="dropdown-divider"></li>
					<li><a class="dropdown-item" href="employeeLogout">Logout</a></li>
				</ul>
			</div>

		</div>
	</nav>
	<br><br>
	<div class="card text-center mx-auto" style="width:600px;">
	  <div class="card-header">
	    Select
	  </div>
	  <div class="card-body">
	  	<form action="AddProduct.jsp">
			<input class="form-control shadow m-10" type="submit" value="Add Product">
		</form>
		<form action="DeleteProduct.jsp">
			<input class="form-control shadow m-10" type="submit" value="Delete Product">
		</form>
	  	<form action="UpdateProduct.jsp">
			<input class="form-control shadow m-10" type="submit" value="Update Product">
		</form>
		<form action="getAllProducts">
			<input class="form-control shadow m-10" type="submit" value="Get All Products">
		</form>
		
	   </div>
	</div>

	<%
	} else {
	%>
	<h2>Invalid username or password</h2>
	<%
	}
	%>
</body>
</html>