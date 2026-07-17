<html>
<title>ProductInventory</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<body>

	<nav class="navbar bg-dark sticky-top" data-bs-theme="dark">
	  <div class="container-fluid">
	    <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
	  </div>
	</nav>
	
	<br>
	<div class="card text-center mx-auto" style="width:600px;">
	  <div class="card-header">
	    Select
	  </div>
	  <div class="card-body">
	  	<form action="Customer.jsp">
			<input class="form-control shadow" type="submit" value="Customer Portal">
		</form>
		
		<form action="EmployeeLogin.jsp">
			<input class="form-control shadow" type="submit" value="Employee Portal">
		</form>
		
		<form action="AdminLogin.jsp">
			<input class="form-control shadow" type="submit" value="Admin Portal">
		</form>
	   </div>
	</div>

</form>
</body>
</html>