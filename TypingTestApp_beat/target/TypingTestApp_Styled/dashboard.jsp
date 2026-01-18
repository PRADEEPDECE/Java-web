<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html><html><head>
  <meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Dashboard - TypeFlow</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
  <link href="assets/css/dark-theme.css" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head><body>
<nav class="navbar navbar-dark bg-transparent px-4 py-3">
  <a class="navbar-brand" href="#">TypeFlow</a>
  <div>
    <span class="small-muted me-3">Hi, <%=user.getUsername()%></span>
    <a class="btn btn-outline-light btn-sm" href="test.jsp"><i class="fa-solid fa-keyboard"></i> Take Test</a>
  </div>
</nav>

<div class="container py-4">
  <div class="row g-4">
    <div class="col-lg-8">
      <div class="card card-dark p-3">
        <h5>WPM & Accuracy</h5>
        <canvas id="typingChart" height="120"></canvas>
      </div>
    </div>
    <div class="col-lg-4">
      <div class="card card-dark p-3">
        <h5>Summary</h5>
        <div id="summary" class="small-muted">Loading...</div>
        <a href="test.jsp" class="btn btn-accent w-100 mt-3">New Test</a>
      </div>
    </div>
  </div>
</div>

<footer><small>TypeFlow • Track your typing in style</small></footer>

<script>
    fetch("ApiServlet?userId=1")
        .then(res => res.json())
        .then(data => {
            const labels = data.map(d => new Date(d.date)); // ISO format parses correctly
            const wpms = data.map(d => d.wpm);

            new Chart(document.getElementById("chart"), {
                type: 'line',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'WPM Over Time',
                        data: wpms,
                        borderColor: 'rgba(75, 192, 192, 1)',
                        backgroundColor: 'rgba(75, 192, 192, 0.2)',
                        fill: true,
                        tension: 0.3
                    }]
                },
                options: {
                    responsive: true,
                    plugins: { legend: { labels: { color: 'white' } } },
                    scales: {
                        x: { type: 'time', time: { unit: 'day' }, ticks: { color: 'white' } },
                        y: { beginAtZero: true, ticks: { color: 'white' } }
                    }
                }
            });
        });

</script>
</body></html>
