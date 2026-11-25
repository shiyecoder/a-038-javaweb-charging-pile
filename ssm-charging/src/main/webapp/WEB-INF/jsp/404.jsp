<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - 页面未找到</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #f0f2f5; display: flex; align-items: center; justify-content: center; min-height: 100vh; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; }
        .error-container { text-align: center; padding: 40px; }
        .error-code { font-size: 120px; font-weight: 700; color: #1677ff; line-height: 1; margin-bottom: 16px; }
        .error-title { font-size: 24px; font-weight: 600; color: #1a2332; margin-bottom: 8px; }
        .error-desc { font-size: 14px; color: #94a3b8; margin-bottom: 32px; }
        .btn-back { background: #1677ff; border: none; padding: 10px 32px; border-radius: 8px; font-size: 14px; }
        .btn-back:hover { background: #3b8cff; }
    </style>
</head>
<body>
<div class="error-container">
    <div class="error-code">404</div>
    <div class="error-title">页面未找到</div>
    <div class="error-desc">抱歉，您访问的页面不存在或已被移除</div>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary btn-back">
        <i class="bi bi-house-door me-1"></i>返回首页
    </a>
</div>
</body>
</html>
