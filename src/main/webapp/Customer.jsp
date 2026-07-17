<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CustomerPortal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript">
	window.onload = function(){
		var msg = document.getElementById("msg");
		if(msg){
			setTimeout(()=>{
				msg.style.display = "none";
			},3000);
		}
	};
</script>
</head>
<body>
	<nav class="navbar bg-dark sticky-top" data-bs-theme="dark">
	  <div class="container-fluid">
	    <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
	  </div>
	</nav>
	<%
		HttpSession session1 = request.getSession();
		String msg = (String)session1.getAttribute("customerMsg");
	%>
	<%
		if(msg!=null){
	%>
	<div class="mx-auto alert alert-primary" id="msg" style="width:600px" role="alert">
	  <%= msg %>
	</div>
	<%
		}
	%>
	<br>
	<div class="card text-center mx-auto" style="width:600px;">
	  <div class="card-header">
	    Select
	  </div>
	  <div class="card-body">	
		<form action="CustomerRegister.jsp">
			<input class="form-control shadow" type="submit" value="Customer Registration">
		</form>
		<br>
		<form action="CustomerLogin.jsp">
			<input class="form-control shadow" type="submit" value="Customer Login">
		</form>
		<br>
		<form action="index.jsp">
			<input class="form-control shadow" type="submit" value="Back">
		</form>
	   </div>
	</div>
	
	
	
</body>
</html>