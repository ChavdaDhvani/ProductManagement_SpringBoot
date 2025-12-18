<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Product Result</title>

			<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
		</head>

		<body>
			<div class="container mt-4">

				<h3 class="text-center mb-4">Product Details</h3>

				<c:if test="${product != null}">
					<table class="table table-bordered">
						<tr>
							<th>ID</th>
							<td>${product.id}</td>
						</tr>
						<tr>
							<th>Name</th>
							<td>${product.name}</td>
						</tr>
						<tr>
							<th>Owner</th>
							<td>${product.owner}</td>
						</tr>
						<tr>
							<th>Type</th>
							<td>${product.type}</td>
						</tr>
						<tr>
							<th>Place</th>
							<td>${product.place}</td>
						</tr>
						<tr>
							<th>Warranty</th>
							<td>${product.warranty}</td>
						</tr>
					</table>
				</c:if>

				<c:if test="${product == null}">
					<div class="alert alert-danger text-center">
						Product not found!
					</div>
				</c:if>

				<div class="text-center">
					<a href="/products" class="btn btn-secondary">Search Again</a>
					<a href="/products" class="btn btn-primary">All Products</a>
				</div>

			</div>
		</body>

		</html>