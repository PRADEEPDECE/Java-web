<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html><html><head>
  <meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Typing Test - TypeFlow</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
  <link href="assets/css/dark-theme.css" rel="stylesheet"/>
  <style>
    .prompt { font-size:1.05rem; letter-spacing:0.2px; }
    .highlight { background: rgba(124,58,237,0.12); padding:2px 6px; border-radius:6px; color: #fff;}
    .meter { font-weight:600; }
  </style>
</head><body>
<nav class="navbar navbar-dark bg-transparent px-4 py-3">
  <a class="navbar-brand" href="dashboard.jsp">TypeFlow</a>
  <div><span class="small-muted">Hello, <%=user.getUsername()%></span></div>
</nav>

<div class="container py-4">
  <div class="row">
    <div class="col-md-8">
      <div class="card card-dark p-3">
        <div class="prompt typing-area" id="prompt">
The quick brown fox jumps over the lazy dog. Practice makes perfect — focus on accuracy and speed.

        </div>
        <textarea id="input" class="form-control form-control-dark mt-3" rows="6" placeholder="Start typing here..."></textarea>
        <div class="d-flex justify-content-between align-items-center mt-3">
          <div>
            <button id="start" class="btn btn-accent"><i class="fa-solid fa-play"></i> Start 60s</button>
            <button id="stop" class="btn btn-outline-light">Stop</button>
          </div>
          <div class="text-end">
            <div class="meter">Time: <span id="timer">60</span>s</div>
            <div class="small-muted">WPM: <span id="wpm">0</span> • Accuracy: <span id="acc">0%</span></div>
          </div>
        </div>
      </div>
    </div>

    <div class="col-md-4">
      <div class="card card-dark p-3">
        <h5>Quick Stats</h5>
        <ul class="list-unstyled small-muted">
          <li><i class="fa-solid fa-chart-line"></i> Track progress on the dashboard</li>
          <li><i class="fa-solid fa-lock"></i> Secure sessions</li>
          <li><i class="fa-solid fa-mobile-screen-button"></i> Responsive layout</li>
        </ul>
        <a href="dashboard.jsp" class="btn btn-accent w-100 mt-3">View Dashboard</a>
      </div>
    </div>
  </div>
</div>

<footer><small>TypeFlow — Dark theme</small></footer>

<script>
    const startBtn = document.getElementById('start');
const stopBtn = document.getElementById('stop');
const input = document.getElementById('input');
const timerEl = document.getElementById('timer');
const wpmEl = document.getElementById('wpm');
const accEl = document.getElementById('acc');

let interval = null;
let timeLeft = 60;

startBtn.addEventListener('click', () => {
  input.focus();
  timeLeft = 60;
  timerEl.innerText = timeLeft;
  if (interval) clearInterval(interval);
  interval = setInterval(() => {
    timeLeft--;
    timerEl.innerText = timeLeft;
    if (timeLeft<=0) { clearInterval(interval); finish(); }
  }, 1000);
});

stopBtn.addEventListener('click', () => {
  if (interval) { clearInterval(interval); finish(); }
});

function finish(){
  const typed = input.value.trim();
  const words = typed.length ? typed.split(/\s+/).filter(Boolean).length : 0;
  const wpm = words;
  const totalChars = document.getElementById('prompt').innerText.length;
  const errors = Math.max(0, totalChars - typed.length);
  const accuracy = totalChars>0 ? Math.max(0, ((typed.length - errors)/typed.length)*100) : 0;
  wpmEl.innerText = wpm;
  accEl.innerText = accuracy.toFixed(1) + '%';

  // send to server
  fetch('typing-result', {
    method:'POST',
    headers: {'Content-Type':'application/json'},
    body: JSON.stringify({userId: <%=user.getId()%>, wpm: wpm, accuracy: accuracy, errors: errors})
  }).then(r=>r.json()).catch(()=>{});
}
</script>
</body></html>
