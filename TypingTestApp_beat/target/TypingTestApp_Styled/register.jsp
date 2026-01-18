<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head>
  <meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Register - TypeFlow</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
  <link href="assets/css/dark-theme.css" rel="stylesheet"/>
</head><body>
<div class="center-vh">
  <div class="card card-dark p-4" style="width:420px;">
    <div class="text-center mb-3">
      <i class="fa-solid fa-user-plus fa-2x" style="color:var(--accent)"></i>
      <h4 class="mt-2">Create Account</h4>
      <p class="small-muted">Join and start tracking your progress</p>
    </div>
    <form method="post" action="register">
      <div class="mb-2">
        <input name="username" class="form-control form-control-dark" placeholder="Username" required/>
      </div>
      <div class="mb-2">
        <input name="email" class="form-control form-control-dark" placeholder="Email"/>
      </div>
      <div class="mb-3">
        <input type="password" name="password" class="form-control form-control-dark" placeholder="Password" required/>
      </div>
      <button class="btn btn-accent w-100 mb-2">Create Account</button>
    </form>
    <div class="text-center small-muted">Already registered? <a href="login.jsp">Login</a></div>
  </div>
</div>
</body></html>
