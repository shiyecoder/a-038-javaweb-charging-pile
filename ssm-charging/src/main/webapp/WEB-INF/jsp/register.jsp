<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册 - 电车充电桩管理系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-page">
    <div class="auth-card register-card">
        <div class="card-header">
            <div class="logo-icon"><i class="bi bi-ev-station"></i></div>
            <h1>创建账号</h1>
            <p class="sub-title">注册后即可使用充电桩管理系统</p>
        </div>
        <form id="registerForm" novalidate>
            <div class="form-group">
                <i class="bi bi-person form-icon"></i>
                <input type="text" class="form-control" id="username" placeholder="用户名" required minlength="2" maxlength="20">
                <div class="invalid-feedback">请输入用户名（2-20个字符）</div>
            </div>
            <div class="form-group">
                <i class="bi bi-lock form-icon"></i>
                <input type="password" class="form-control" id="password" placeholder="密码" required minlength="3" maxlength="20">
                <div class="invalid-feedback">请输入密码（3-20个字符）</div>
            </div>
            <div class="form-group">
                <i class="bi bi-lock form-icon"></i>
                <input type="password" class="form-control" id="confirmPassword" placeholder="确认密码" required>
                <div class="invalid-feedback">请再次输入密码</div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <i class="bi bi-person-vcard form-icon"></i>
                    <input type="text" class="form-control" id="realName" placeholder="真实姓名" required>
                    <div class="invalid-feedback">请输入真实姓名</div>
                </div>
                <div class="form-group">
                    <i class="bi bi-phone form-icon"></i>
                    <input type="text" class="form-control" id="phone" placeholder="手机号" required pattern="^1[3-9]\d{9}$">
                    <div class="invalid-feedback">请输入正确的手机号</div>
                </div>
            </div>
            <button type="submit" class="btn-primary-custom" id="registerBtn">注 册</button>
        </form>
        <div class="card-bottom">
            <span>已有账号？</span>
            <a href="${pageContext.request.contextPath}/login">返回登录</a>
        </div>
    </div>
    <div class="auth-copyright">&copy; 2025 电车充电桩管理系统</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.7.0/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
var ctx = '${pageContext.request.contextPath}';
$(function() {
    $('#registerForm').on('submit', function(e) {
        e.preventDefault();
        var form = this;
        if (!form.checkValidity()) { $(form).addClass('was-validated'); return; }

        var pwd = $('#password').val(), cpwd = $('#confirmPassword').val();
        if (pwd !== cpwd) { alert('两次输入的密码不一致'); return; }

        var $btn = $('#registerBtn');
        $btn.prop('disabled', true).text('注册中...');

        $.ajax({
            url: ctx + '/doRegister',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify({
                username: $.trim($('#username').val()),
                password: pwd,
                realName: $.trim($('#realName').val()),
                phone: $.trim($('#phone').val())
            }),
            success: function(res) {
                if (res.code === 200) {
                    alert('注册成功，请登录');
                    window.location.href = ctx + '/login';
                } else {
                    alert(res.message || '注册失败');
                    $btn.prop('disabled', false).text('注 册');
                }
            },
            error: function() {
                alert('网络错误，请稍后重试');
                $btn.prop('disabled', false).text('注 册');
            }
        });
    });
});
</script>
</body>
</html>
