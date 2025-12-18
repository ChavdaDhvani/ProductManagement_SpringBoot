<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Add Product</title>

		<!-- Bootstrap -->
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
	</head>

	<body>
		<div class="container mt-5" style="margin-bottom: 20px;">
			<div class="card shadow">
				<div class="card-header bg-primary text-white text-center">
					<h4>Add Product</h4>
				</div>

				<div class="card-body">
					<form action="/product" method="post">
						<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />



						<div class="mb-3">
							<label class="form-label">Name</label>
							<input type="text" name="name" class="form-control" required>
						</div>

						<div class="mb-3">
							<label class="form-label">Owner</label>
							<input type="text" name="owner" class="form-control">
						</div>

						<div class="mb-3">
							<label class="form-label">Type</label>
							<input type="text" name="type" class="form-control">
						</div>

						<div class="mb-3">
							<label class="form-label">Place</label>
							<input type="text" name="place" class="form-control">
						</div>

						<div class="mb-3">
							<label class="form-label">Warranty Year</label>
							<input type="number" name="warranty" class="form-control">
						</div>

						<div class="text-center">
							<button class="btn btn-success">Save Product</button>
							<a href="/products" class="btn btn-secondary">View Products</a>
						</div>

					</form>
				</div>
			</div>
		</div>
	</body>

	</html>