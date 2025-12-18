<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Edit Product</title>

		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
	</head>

	<body>
		<div class="container mt-5">
			<div class="card shadow">
				<div class="card-header bg-warning text-center">
					<h4>Edit Product</h4>
				</div>

				<div class="card-body">
					<form action="/updateProduct" method="post">
						<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

						<!-- ID hidden -->
						<input type="hidden" name="id" value="${product.id}">

						<div class="mb-3">
							<label class="form-label">Name</label>
							<input type="text" name="name" value="${product.name}" class="form-control" required>
						</div>

						<div class="mb-3">
							<label class="form-label">Owner</label>
							<input type="text" name="owner" value="${product.owner}" class="form-control">
						</div>

						<div class="mb-3">
							<label class="form-label">Type</label>
							<input type="text" name="type" value="${product.type}" class="form-control">
						</div>

						<div class="mb-3">
							<label class="form-label">Place</label>
							<input type="text" name="place" value="${product.place}" class="form-control">
						</div>

						<div class="mb-3">
							<label class="form-label">Warranty</label>
							<input type="number" name="warranty" value="${product.warranty}" class="form-control">
						</div>

						<div class="text-center">
							<button class="btn btn-success">Update</button>
							<a href="/products" class="btn btn-secondary">Cancel</a>
						</div>

					</form>
				</div>
			</div>
		</div>
	</body>

	</html>