<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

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

                    <h4 class="text-center mb-4">Login</h4>

                    <!-- 🔐 FORM LOGIN -->
                    <form action="/login" method="post">

                        <div class="mb-3">
                            <label>Email</label>
                            <input type="email" name="email" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>

                        <button type="submit" class="btn btn-primary w-100">
                            Login
                        </button>
                    </form>

					<a href="/oauth2/authorization/google" style="display:flex; align-items:center; text-decoration:none; color:#000;">
					    <img src="https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg" 
					         style="width:20px; height:20px; margin-right:8px;" alt="Google logo">
					    Sign in with Google
					</a>



                    <div class="text-center mt-3">
                        <small>
                            Don't have an account?
                            <a href="/register">Register</a>
                        </small>
                    </div>

          
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>