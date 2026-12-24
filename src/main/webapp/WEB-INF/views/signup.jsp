<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sign Up · ZyberBite</title>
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
      <div class="badge-emoji">🎉</div>
      <h1>Create your account</h1>
      <p class="sub">Join in seconds &amp; start ordering.</p>

      <div class="seg">
        <a href="${ctx}/login">Sign In</a>
        <a href="${ctx}/signup" class="active">Sign Up</a>
      </div>

      <c:if test="${not empty error}">
        <div class="alert alert-error"><span>⚠️</span><span>${error}</span></div>
      </c:if>

      <form method="post" action="${ctx}/signup" id="signupForm" novalidate>
        <div class="field">
          <label for="fullName">Full name</label>
          <div class="iw">
            <span class="ico">👤</span>
            <input type="text" id="fullName" name="fullName" placeholder="John Doe"
                   value="${param.fullName}" required>
          </div>
        </div>

        <div class="field">
          <label for="email">Email address</label>
          <div class="iw">
            <span class="ico">📧</span>
            <input type="email" id="email" name="email" placeholder="you@example.com"
                   value="${param.email}" required>
          </div>
          <div class="hint err" id="emailErr" style="display:none">Please enter a valid email.</div>
        </div>

        <div class="field">
          <label for="phone">Phone <span style="font-weight:400;color:#bdb3a9">(optional)</span></label>
          <div class="iw">
            <span class="ico">📱</span>
            <input type="text" id="phone" name="phone" placeholder="07X XXX XXXX" value="${param.phone}">
          </div>
        </div>

        <div class="field">
          <label for="password">Password</label>
          <div class="iw">
            <span class="ico">🔒</span>
            <input type="password" id="password" name="password" placeholder="At least 6 characters"
                   minlength="6" required oninput="checkStrength()">
            <button type="button" class="toggle-pw" onclick="togglePw('password',this)">👁️</button>
          </div>
          <div class="pw-meter"><span id="pwBar"></span></div>
          <div class="pw-label" id="pwLabel">Use 6+ characters with letters &amp; numbers.</div>
        </div>

        <div class="field">
          <label for="confirm">Confirm password</label>
          <div class="iw">
            <span class="ico">🔁</span>
            <input type="password" id="confirm" name="confirm" placeholder="Re-enter password"
                   required oninput="checkMatch()">
          </div>
          <div class="hint err" id="matchErr" style="display:none">Passwords do not match.</div>
        </div>

        <button type="submit" class="btn-auth">Create Account →</button>
      </form>

      <div class="divider">or</div>
      <p class="auth-footnote">Already have an account? <a href="${ctx}/login">Sign In</a></p>
    </div>
  </div>

  <script>
    function togglePw(id, btn){
      const f = document.getElementById(id);
      const show = f.type === 'password';
      f.type = show ? 'text' : 'password';
      btn.textContent = show ? '🙈' : '👁️';
    }
    function checkStrength(){
      const v = document.getElementById('password').value;
      const bar = document.getElementById('pwBar'), label = document.getElementById('pwLabel');
      let s = 0;
      if(v.length>=6) s++; if(/[A-Z]/.test(v)) s++; if(/[0-9]/.test(v)) s++; if(/[^A-Za-z0-9]/.test(v)) s++;
      const colors=['#ef4444','#f59e0b','#eab308','#22c55e'], texts=['Weak','Fair','Good','Strong'];
      if(v.length===0){bar.style.width='0';label.textContent='Use 6+ characters with letters & numbers.';label.style.color='#9ca3af';return;}
      const i=Math.max(1,s)-1;
      bar.style.width=(s*25)+'%'; bar.style.background=colors[i];
      label.textContent='Strength: '+texts[i]; label.style.color=colors[i];
    }
    function checkMatch(){
      const p=document.getElementById('password').value, c=document.getElementById('confirm').value;
      const err=document.getElementById('matchErr'), ok=(c===''||p===c);
      err.style.display=ok?'none':'block';
      document.getElementById('confirm').classList.toggle('invalid',!ok);
      return ok;
    }
    document.getElementById('signupForm').addEventListener('submit', function(e){
      const email=document.getElementById('email'), pw=document.getElementById('password');
      const emailOk=/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value.trim());
      document.getElementById('emailErr').style.display=emailOk?'none':'block';
      email.classList.toggle('invalid',!emailOk);
      const matchOk=checkMatch(), lenOk=pw.value.length>=6;
      if(!lenOk) pw.classList.add('invalid');
      if(!emailOk||!matchOk||!lenOk) e.preventDefault();
    });
    // floating food
    (function(){
      const foods=['🍕','🍔','🌮','🍜','🍩','🍟','🥤','🍣','🧁','🥗'];
      const wrap=document.getElementById('foodRain');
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
