<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html><head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Typing Test - Home</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
  <link href="assets/css/dark-theme.css" rel="stylesheet"/>
</head>
<body>
<nav class="navbar navbar-dark bg-transparent px-4 py-3">
  <a class="navbar-brand" href="#">TypeFlow</a>
  <div>
    <a class="btn btn-outline-light me-2" href="login.jsp">Login</a>
    <a class="btn btn-accent" href="register.jsp">Get Started</a>
  </div>
</nav>

<section class="center-vh text-center">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-md-8">
        <div class="card card-dark p-4">
          <h1 style="font-size:2.4rem">Improve your typing. Track your progress.</h1>
          <p class="small-muted">Lightning-fast typing tests, beautiful analytics and progress tracking.</p>
          <div class="mt-4">
            <a href="test.jsp" class="btn btn-accent btn-lg me-2"><i class="fa-solid fa-keyboard"></i> Take Test</a>
            <a href="dashboard.jsp" class="btn btn-outline-light btn-lg">Your Dashboard</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<footer>
  <small>Made with ❤️ — Dark mode theme</small>
</footer>
</body></html>
