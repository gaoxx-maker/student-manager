<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>学生管理系统</title>
    <style>
        body { font-family: 'Microsoft YaHei',sans-serif; background: #1890ff;
               display:flex; justify-content:center; align-items:center; height:100vh; margin:0; }
        .card { background: #fff; padding: 60px 80px; border-radius: 12px; text-align: center;
                box-shadow: 0 4px 20px rgba(0,0,0,0.2); }
        h1 { color: #333; margin-bottom: 8px; }
        p { color: #999; margin-bottom: 32px; }
        a { display: inline-block; padding: 12px 40px; background: #1890ff; color: #fff;
            text-decoration: none; border-radius: 6px; font-size: 18px; }
        a:hover { opacity: 0.85; }
    </style>
</head>
<body>
    <div class="card">
        <h1>📚 学生管理系统</h1>
        <p>SpringMVC + Mybatis + Freemarker + MySQL</p>
        <a href="${pageContext.request.contextPath}/student/list">进入系统</a>
    </div>
</body>
</html>
