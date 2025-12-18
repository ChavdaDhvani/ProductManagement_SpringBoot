<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Product List</title>

			<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
		</head>

		<body>

			<!-- 🔹 HEADER / NAVBAR (COMPACT – SAME LINE) -->
			<nav class="navbar navbar-dark bg-dark shadow py-2">
				<div class="container-fluid px-3
                d-flex
                align-items-center
                justify-content-between
                flex-nowrap">

					<!-- BRAND -->
					<a class="navbar-brand fw-bold fs-6 mb-0" href="/products">
						Product Management
					</a>

					<!-- RIGHT CONTENT -->
					<div class="d-flex align-items-center gap-2 flex-nowrap">

						<!-- 🔍 SEARCH -->
						<form action="/search" method="get" class="d-flex align-items-center">
							<input type="text" name="name" class="form-control form-control-sm me-1"
								placeholder="Search" style="width: 140px;" required>
							<button class="btn btn-outline-light btn-sm">
								Go
							</button>
						</form>

						<!-- ➕ ADD BUTTON -->
						<a href="/product" class="btn btn-warning btn-sm fw-semibold">
							+ Add
						</a>

					</div>
				</div>
			</nav>

			<!-- 🔹 TABLE SECTION -->
			<div class="container mt-4">

				<h5 class="text-center mb-3">Product Details</h5>

				<div class="table-responsive">
					<table class="table table-bordered table-striped table-hover table-sm">
						<thead class="table-dark">
							<tr>
								<th>ID</th>
								<th>Name</th>
								<th>Owner</th>
								<th>Type</th>
								<th>Place</th>
								<th>Warranty</th>
								<th>Actions</th>
							</tr>
						</thead>

						<tbody>
							<c:forEach var="p" items="${products}">
								<tr>
									<td>${p.id}</td>
									<td>${p.name}</td>
									<td>${p.owner}</td>
									<td>${p.type}</td>
									<td>${p.place}</td>
									<td>${p.warranty}</td>
									<td>
										<a href="/editProduct?id=${p.id}" class="btn btn-warning btn-sm">
											Edit
										</a>

										<form action="/deleteProduct" method="post" style="display:inline;"
											onsubmit="return confirm('Delete this product?');">
											<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
											<input type="hidden" name="id" value="${p.id}">
											<button class="btn btn-danger btn-sm">
												Delete
											</button>
										</form>
									</td>
								</tr>
							</c:forEach>

							<c:if test="${empty products}">
								<tr>
									<td colspan="7" class="text-center text-muted">
										No products found
									</td>
								</tr>
							</c:if>
						</tbody>
					</table>
				</div>

			</div>

		</body>

		</html>