<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CustomerLogin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<script type="text/javascript">
	window.onload = function() {
	    var msg = document.querySelector(".msg");
	    if (msg) {
	        setTimeout(() => {
	            msg.style.display = "none";
	        }, 3000);
	    }
	};
</script>
<body>
	<nav class="navbar bg-dark sticky-top mb-10" data-bs-theme="dark">
	  <div class="container-fluid">
	    <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
	  </div>
	</nav>
	<%
		HttpSession session1 = request.getSession();
		String loginFail = (String)session1.getAttribute("failLoginMeassge");
		String logout = (String)session1.getAttribute("logoutMessage");
		String reset = (String)session1.getAttribute("resetPassMessage");
	%>
	<%
		if(loginFail!=null){
	%>
	<div class="mx-auto alert alert-primary msg" style="width:600px" role="alert">
	  <%= loginFail %>
	</div>
	<%
		}else if(logout!=null){
	%>
	<div class="mx-auto alert alert-primary msg" style="width:600px" role="alert">
	  <%= logout %>
	</div>
	<%
		}else if(reset!=null){
	%>
	<div class="mx-auto alert alert-primary msg" style="width:600px" role="alert">
	  <%= reset %>
	</div>
	<%
		}
	%>
	<br>
	<div class="card mx-auto" style="width:600px">
	  <div class="card-header text-center">
	    Customer Login
	  </div>
	  <div class="card-body">
		<form action="customerLogin" method="post">
			<div class="mb-3">
			  <label for="username" class="form-label">Username</label>
			  <input type="text" class="form-control" name="username" id="username" placeholder="Enter username" required>
			</div>
			<div class="mb-3">
			  <label for="password" class="form-label">Password</label>
			  <input type="text" class="form-control" name="password" id="password" placeholder="Enter password" required>
			</div>
			
			<button type="submit" class="btn btn-primary">Login</button>
		</form>
		<a href="ForgotPassword.jsp">Forgot Password?</a><br>
		<a href="CustomerRegister.jsp">New User? Register Here</a><br><br>
		<form action="Customer.jsp">
			<button type="submit" class="btn btn-secondary">Back</button>
		</form>
	   </div>
	</div>
	
	
</body>
</html>