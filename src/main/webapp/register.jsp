<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Đăng ký tải nhạc</title>
  <link rel="stylesheet" href="styles/style.css">
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f4f5;
      padding: 40px;
    }
    header h1 {
      margin-bottom: 20px;
      color: #2563eb;
    }
    form {
      max-width: 400px;
      margin: 0 auto;
      background: #fff;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }
    label {
      display: block;
      margin-top: 12px;
      margin-bottom: 4px;
      font-weight: bold;
    }
    input {
      width: 100%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 4px;
    }
    .error-msg {
      color: #ef4444;
      font-size: 12px;
      margin-top: 4px;
      display: none;
    }
    .is-invalid {
      border-color: #ef4444 !important;
      box-shadow: 0 0 0 2px rgba(239, 68, 68, 0.15) !important;
    }
    .btn {
      margin-top: 20px;
      width: 100%;
      padding: 10px;
      background: #2563eb;
      color: #fff;
      border: none;
      border-radius: 4px;
      font-weight: bold;
      cursor: pointer;
    }
    .btn[disabled] {
      opacity: 0.7;
      cursor: not-allowed;
    }
  </style>
</head>
<body>
<header>
  <h1>Đăng ký tải nhạc</h1>
</header>

<form id="regForm" 
      action="${pageContext.request.contextPath}/download" 
      method="post" 
      novalidate>
  <!-- rất quan trọng: action hidden -->
  <input type="hidden" name="action" value="registerUser">

  <label for="email">Email:</label>
  <input id="email" type="email" name="email" required>
  <div id="err-email" class="error-msg">Vui lòng nhập email</div>

  <label for="firstName">Họ:</label>
  <input id="firstName" type="text" name="firstName" required>
  <div id="err-first" class="error-msg">Vui lòng nhập họ</div>

  <label for="lastName">Tên:</label>
  <input id="lastName" type="text" name="lastName" required>
  <div id="err-last" class="error-msg">Vui lòng nhập tên</div>

  <button id="submitBtn" type="submit" class="btn">Đăng ký</button>
</form>
      <% String err = (String) request.getAttribute("error");
   if (err != null) { %>
  <div style="color:#ef4444; margin:10px 0; font-size:14px;"><%= err %></div>
<% } %>


<script>
(function() {
  const f = document.getElementById('regForm');
  const btn = document.getElementById('submitBtn');
  const fields = [
    {id:'email', err:'err-email'},
    {id:'firstName', err:'err-first'},
    {id:'lastName', err:'err-last'}
  ];

  function showError(input, errEl, show) {
    input.classList.toggle('is-invalid', show);
    errEl.style.display = show ? 'block' : 'none';
  }

  fields.forEach(({id, err}) => {
    const input = document.getElementById(id);
    const errEl = document.getElementById(err);
    input.addEventListener('input', () => showError(input, errEl, false));
  });

  f.addEventListener('submit', function(e) {
    let ok = true;
    fields.forEach(({id, err}) => {
      const input = document.getElementById(id);
      const errEl = document.getElementById(err);
      const valid = input.value.trim() !== '';
      showError(input, errEl, !valid);
      if (!valid) ok = false;
    });

    if (!ok) {
      e.preventDefault();
      return;
    }

    btn.disabled = true;
    btn.textContent = 'Đang xử lý…';
    // form vẫn POST về servlet bình thường
  });
})();
</script>
</body>
</html>
