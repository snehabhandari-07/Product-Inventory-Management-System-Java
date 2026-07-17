<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NewPasswordPage</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
	<nav class="navbar bg-dark sticky-top" data-bs-theme="dark">
	  <div class="container-fluid">
	    <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
	  </div>
	</nav>
	<%
		HttpSession session1 = request.getSession();
		String email = (String)session1.getAttribute("email");
	%>
	<%
		if(email != null){
	%>
	<br>
	<div class="card mx-auto" style="width:600px">
	  <div class="card-header text-center">
	    Reset Password
	  </div>
	  <div class="card-body">
		<form action="newEmployeePassword" method="post">
			<div class="mb-3">
			  <label for="newPass" class="form-label">New Password</label>
			  <input type="password" class="form-control" name="newPass" id="newPass" placeholder="Enter new password"  pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[@$!%*?&]).{8,}$" required>
			</div>
			<div class="mb-3">
			  <label for="confirmPass" class="form-label">Confirm Password</label>
			  <input type="password" class="form-control" name="confirmPass" id="confirmPass" placeholder="Confirm password"  pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[@$!%*?&]).{8,}$" required>
			</div>
			<button type="submit" class="btn btn-primary">Reset</button>
		</form><br>
		
	   </div>
	</div>
	<%
		}else{
	%>
	<h2>Invalid Email !!</h2>
	<%
		}
	%>
</body>
</html>