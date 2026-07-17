<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CustomerRegister</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
	<nav class="navbar bg-dark sticky-top" data-bs-theme="dark">
	  <div class="container-fluid">
	    <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
	  </div>
	</nav>
	
	<br>
	<div class="card mx-auto shadow" style="width:600px">
	  <div class="card-header text-center">
	    Customer Registration Form
	  </div>
	  <div class="card-body">	
		<form action="customerRegister" method="post">
			<div class="mb-3">
			  <label for="id" class="form-label">Id</label>
			  <input type="number" class="form-control" name="id" id="id" placeholder="Enter id" min="1" required>
			</div>
			<div class="mb-3">
			  <label for="name" class="form-label">Name</label>
			  <input type="text" class="form-control" id="name" placeholder="Enter Name" pattern="[A-Za-z ]{3,30}" required>
			</div>
			<div class="mb-3">
			  <label for="mobno" class="form-label">Mobile no</label>
			  <input type="text" class="form-control" name="mobno" id="mobno" placeholder="Enter mobile number" maxlength="10" required>
			</div>
			<div class="mb-3">
			  <label for="email" class="form-label">Email</label>
			  <input type="text" class="form-control" id="email" name="email" placeholder="Enter email address" required>
			</div>
			<div class="mb-3">
			  <label for="username" class="form-label">Username</label>
			  <input type="text" class="form-control" name="username" id="username" placeholder="Enter username" pattern="[A-Za-z0-9_]{5,15}" required>
			</div>
			<div class="mb-3">
			  <label for="password" class="form-label">Password</label>
			  <input type="text" class="form-control" id="password" name="password" placeholder="Enter password" pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[@$!%*?&]).{8,}$" required>
			</div>
		
			<button type="submit" class="btn btn-primary">Register</button>
		</form>
		<br>
		Already have an account? <a href="CustomerLogin.jsp">Click here</a><br><br>
		<form action="Customer.jsp">
			<button type="submit" class="btn btn-secondary">Back</button>
		</form>
	   </div>
	</div>
	<br>
	
</body>
</html>