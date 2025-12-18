<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">

            <div class="card shadow">
                <div class="card-body">

                    <h4 class="text-center mb-4">Create Account</h4>

                    <form action="register" method="post">
						
                        <div class="mb-3">
                            <label>Name</label>
                            <input type="text" name="name"
                                   class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label>Email</label>
                            <input type="email" name="email"
                                   class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" name="password"
                                   class="form-control" required>
                        </div>

                        <button type="submit" class="btn btn-success w-100">
                            Register
                        </button>

                    </form>

                    <div class="text-center mt-3">
                        <small>
                            Already have an account?
                            <a href="login">Login</a>
                        </small>
                    </div>

                    <p class="text-danger text-center mt-2">
                        ${error}
                    </p>

                    <p class="text-success text-center mt-2">
                        ${msg}
                    </p>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
