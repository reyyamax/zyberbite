<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sign In · ZyberBite</title>
  <link rel="stylesheet" href="${ctx}/assets/css/auth.css">
</head>
<body class="auth-body" data-ctx="${ctx}">

  <!-- animated background -->
  <div class="bg-blobs">
    <div class="blob b1"></div><div class="blob b2"></div><div class="blob b3"></div>
  </div>
  <div class="food-rain" id="foodRain"></div>

  <!-- top bar -->
  <div class="auth-top">
    <div class="mark">ZyberBite 🍔</div>
    <a href="${ctx}/home" class="back">← Back to menu</a>
  </div>

  <!-- card -->
  <div class="auth-stage">
    <div class="glass">
      <div class="badge-emoji">😋</div>
      <h1>Welcome back!</h1>
      <p class="sub">Sign in to keep the good food coming.</p>

      <div class="seg">
        <a href="${ctx}/login" class="active">Sign In</a>
        <a href="${ctx}/signup">Sign Up</a>
      </div>

      <c:if test="${not empty error}">
        <div class="alert alert-error"><span>⚠️</span><span>${error}</span></div>
      </c:if>
      <c:if test="${not empty message}">
        <div class="alert alert-success"><span>✅</span><span>${message}</span></div>
      </c:if>

      <form method="post" action="${ctx}/login" id="loginForm" novalidate>
        <div class="field">
          <label for="email">Email address</label>
          <div class="iw">
            <span class="ico">📧</span>
            <input type="email" id="email" name="email" placeholder="you@example.com"
                   value="${param.email}" required autocomplete="email">
          </div>
          <div class="hint err" id="emailErr" style="display:none">Please enter a valid email.</div>
        </div>

        <div class="field">
          <label for="password">Password</label>
          <div class="iw">
            <span class="ico">🔒</span>
            <input type="password" id="password" name="password" placeholder="••••••••"
                   required autocomplete="current-password">
            <button type="button" class="toggle-pw" onclick="togglePw('password',this)">👁️</button>
          </div>
        </div>

        <div class="row-between">
          <label class="remember"><input type="checkbox" name="remember"> Remember me</label>
          <a href="#" class="link-o" onclick="alert('Password reset is not part of this demo build.');return false;">Forgot password?</a>
        </div>

        <button type="submit" class="btn-auth">Sign In →</button>
      </form>
    </div>
  </div>

  <script>
    function togglePw(id, btn){
      const f = document.getElementById(id);
      const show = f.type === 'password';
      f.type = show ? 'text' : 'password';
      btn.textContent = show ? '🙈' : '👁️';
    }
    document.getElementById('loginForm').addEventListener('submit', function(e){
      const email = document.getElementById('email');
      const ok = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value.trim());
      document.getElementById('emailErr').style.display = ok ? 'none' : 'block';
      email.classList.toggle('invalid', !ok);
      if(!ok){ e.preventDefault(); email.focus(); }
    });
    // floating food
    (function(){
      const foods = ['🍕','🍔','🌮','🍜','🍩','🍟','🥤','🍣','🧁','🥗'];
      const wrap = document.getElementById('foodRain');
      for(let i=0;i<14;i++){
        const s=document.createElement('span');
        s.textContent=foods[Math.floor(Math.random()*foods.length)];
        s.style.left=Math.random()*100+'%';
        s.style.fontSize=(1.3+Math.random()*1.6)+'rem';
        s.style.animationDuration=(9+Math.random()*10)+'s';
        s.style.animationDelay=(-Math.random()*12)+'s';
        wrap.appendChild(s);
      }
    })();
  </script>
</body>
</html>
