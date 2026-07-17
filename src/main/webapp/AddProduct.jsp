<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AddProduct</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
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
</head>
<body>
	<nav class="navbar bg-dark sticky-top" data-bs-theme="dark">
	  <div class="container-fluid">
	    <a class="navbar-brand" href="index.jsp">Product Inventory System</a>
	  </div>
	</nav>
	<%
		HttpSession session1 = request.getSession();
		String addMsg = (String)session1.getAttribute("addProductMessage");
	
	%>
	<%
		if(addMsg!=null){
	%>
	<div class="mx-auto alert alert-primary msg" style="width:600px" role="alert">
	  <%= addMsg %>
	</div>
	<%
		}
	%>
	<br>
	<div class="card mx-auto shadow" style="width:600px">
	  <div class="card-header text-center">
	    Add Product
	  </div>
	  <div class="card-body">	
		<form action="addProduct" method="post">
			<div class="mb-3">
			  <label for="id" class="form-label">Id</label>
			  <input type="number" class="form-control" name="id" id="id" placeholder="Enter id" min="1" required>
			</div>
			<div class="mb-3">
			  <label for="name" class="form-label">Name</label>
			  <input type="text" class="form-control" id="name" placeholder="Enter Product Name" required>
			</div>
			<div class="mb-3">
			  <label for="brand" class="form-label">Brand</label>
			  <input type="text" class="form-control" name="brand" id="brand" placeholder="Enter Product Brand" required>
			</div>
			<div class="mb-3">
			  <label for="price" class="form-label">Price</label>
			  <input type="number" class="form-control" id="price" name="price" placeholder="Enter Product Price" required>
			</div>
			<div class="mb-3">
			  <label for="quantity" class="form-label">Quantity</label>
			  <input type="number" class="form-control" name="quantity" id="quantity" placeholder="Enter Product Quantity" required>
			</div>
		
			<button type="submit" class="btn btn-primary">Add</button>
		</form>
		<br>
		
		<form action="EmployeeHome.jsp">
			<button type="submit" class="btn btn-secondary">Back</button>
		</form>
	   </div>
	</div>
	<br>
	
</body>
</html>