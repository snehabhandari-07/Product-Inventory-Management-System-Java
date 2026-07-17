<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AdminLogin</title>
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
	
	<br>
	<%
		HttpSession session1 = request.getSession();
		String found = (String)session1.getAttribute("idFoundMessage");
		String notFound = (String)session1.getAttribute("invalidIdMessage");
	%>
	<%
		if(notFound!=null){
	%>
	<div class="mx-auto alert alert-primary msg" style="width:600px" role="alert">
	  <%= notFound %>
	</div>
	<%
		session1.removeAttribute("invalidMessage");
	%>
	<%
		}
	%>
	<div class="card mx-auto" style="width:600px">
	  <div class="card-header text-center">
	     Update
	  </div>
	  <div class="card-body">
		<form action="checkProduct" method="post">
			<div class="mb-3">
			  <label for="id" class="form-label">Id:</label>
			  <input type="text" class="form-control" name="id" id="id" placeholder="Enter id" required>
			</div>
			<button type="submit" class="btn btn-primary">Check</button>
		</form>
		<br>
		<form action="EmployeeHome.jsp">
			<button type="submit" class="btn btn-secondary">Back</button>
		</form>
	   </div>
	</div>
	<% if(found!=null){ %>
	<div class="card mx-auto mt-4" style="width:600px">
	  <div class="card-body">
	    <form action="UpdateOptions.jsp" method="get">
	      <div class="mb-3">
	        <label for="field" class="form-label">Choose field to update:</label>
	        <select class="form-select" name="option" id="field" required>
	          <option value="">-- Select --</option>
	          <option value="Name">Name</option>
	          <option value="Brand">Brand</option>
	          <option value="Price">Price</option>
	        </select>
	      </div>
	      <button type="submit" class="btn btn-primary">Update</button>
	    </form>
	  </div>
	</div>
	
<% } %>
	
	
</body>
</html>