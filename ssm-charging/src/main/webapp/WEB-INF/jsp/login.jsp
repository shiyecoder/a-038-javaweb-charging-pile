<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 电车充电桩管理系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-page">
    <div class="auth-card">
        <div class="card-header">
            <div class="logo-icon"><i class="bi bi-ev-station"></i></div>
            <h1>电车充电桩管理系统</h1>
            <p class="sub-title">EV Charging Pile Management System</p>
        </div>
        <form id="loginForm" novalidate>
            <div class="form-group">
                <i class="bi bi-person form-icon"></i>
                <input type="text" class="form-control" id="username" name="username" placeholder="用户名" required minlength="2" maxlength="20">
                <div class="invalid-feedback">请输入用户名（2-20个字符）</div>
            </div>
            <div class="form-group">
                <i class="bi bi-lock form-icon"></i>
                <input type="password" class="form-control" id="password" name="password" placeholder="密码" required minlength="3" maxlength="20">
                <div class="invalid-feedback">请输入密码（3-20个字符）</div>
            </div>
            <div class="form-check">
                <input class="form-check-input" type="checkbox" id="rememberMe">
                <label class="form-check-label" for="rememberMe">记住账号</label>
            </div>
            <button type="submit" class="btn-primary-custom" id="loginBtn">登 录</button>
        </form>
        <div class="card-bottom">
            <span>还没有账号？</span>
            <a href="${pageContext.request.contextPath}/register">立即注册</a>
        </div>
    </div>
    <div class="auth-copyright">&copy; 2025 电车充电桩管理系统</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.7.0/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
var ctx = '${pageContext.request.contextPath}';
$(function() {
    var saved = localStorage.getItem('rememberedUsername');
    if (saved) { $('#username').val(saved); $('#rememberMe').prop('checked', true); }

    $('#loginForm').on('submit', function(e) {
        e.preventDefault();
        var form = this;
        if (!form.checkValidity()) { $(form).addClass('was-validated'); return; }

        var username = $.trim($('#username').val());
        var password = $.trim($('#password').val());
        var $btn = $('#loginBtn');
        $btn.prop('disabled', true).text('登录中...');

        $.ajax({
            url: ctx + '/doLogin',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify({username: username, password: password}),
            success: function(res) {
                if (res.code === 200) {
                    if ($('#rememberMe').is(':checked')) {
                        localStorage.setItem('rememberedUsername', username);
                    } else {
                        localStorage.removeItem('rememberedUsername');
                    }
                    window.location.href = ctx + '/dashboard';
                } else {
                    alert(res.message || '登录失败');
                    $btn.prop('disabled', false).text('登 录');
                }
            },
            error: function() {
                alert('网络错误，请稍后重试');
                $btn.prop('disabled', false).text('登 录');
            }
        });
    });
});
</script>
</body>
</html>
