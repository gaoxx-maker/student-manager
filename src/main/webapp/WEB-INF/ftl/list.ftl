<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>学生管理系统</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family: 'Microsoft YaHei', Arial, sans-serif; background: #f0f2f5; }
        .header { background: #1890ff; color: #fff; padding: 18px 30px; font-size: 20px; }
        .container { width: 90%; max-width: 1000px; margin: 24px auto; }
        .toolbar { margin-bottom: 16px; display: flex; justify-content: space-between; }
        .btn { display: inline-block; padding: 8px 18px; border: none; border-radius: 4px;
               cursor: pointer; text-decoration: none; font-size: 14px; color: #fff; }
        .btn-blue { background: #1890ff; }
        .btn-green { background: #52c41a; }
        .btn-orange { background: #fa8c16; }
        .btn-red { background: #ff4d4f; }
        .btn:hover { opacity: 0.85; }
        .msg { background: #f6ffed; border: 1px solid #b7eb8f; padding: 10px 16px;
               border-radius: 4px; margin-bottom: 16px; color: #389e0d; }
        table { width: 100%; border-collapse: collapse; background: #fff; border-radius: 6px;
                overflow: hidden; box-shadow: 0 1px 4px rgba(0,0,0,0.1); }
        th { background: #fafafa; padding: 12px 16px; text-align: left; font-weight: 600;
             border-bottom: 2px solid #e8e8e8; }
        td { padding: 10px 16px; border-bottom: 1px solid #f0f0f0; }
        tr:hover { background: #f5f5f5; }
        .search-box { padding: 8px 12px; border: 1px solid #d9d9d9; border-radius: 4px;
                      width: 200px; font-size: 14px; }
        .empty { text-align: center; padding: 40px; color: #999; }
    </style>
</head>
<body>
    <div class="header">📚 学生管理系统</div>
    <div class="container">
        <#if msg??>
            <div class="msg">${msg}</div>
        </#if>
        <div class="toolbar">
            <a href="/student-manager/student/add" class="btn btn-green">+ 新增学生</a>
            <form action="/student-manager/student/list" method="get" style="display:inline">
                <input type="text" name="keyword" class="search-box"
                       placeholder="搜索姓名或专业" value="${keyword!''}">
                <button type="submit" class="btn btn-blue">搜索</button>
                <#if keyword??>
                    <a href="/student-manager/student/list" class="btn btn-orange">清除</a>
                </#if>
            </form>
        </div>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>姓名</th>
                    <th>性别</th>
                    <th>年龄</th>
                    <th>专业</th>
                    <th>电话</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <#if students?? && students?size gt 0>
                    <#list students as s>
                    <tr>
                        <td>${s.id}</td>
                        <td>${s.name}</td>
                        <td>${s.gender}</td>
                        <td>${s.age}</td>
                        <td>${s.major}</td>
                        <td>${s.phone}</td>
                        <td>
                            <a href="/student-manager/student/edit/${s.id}" class="btn btn-blue" style="padding:4px 10px;font-size:12px">编辑</a>
                            <a href="/student-manager/student/delete/${s.id}" class="btn btn-red" style="padding:4px 10px;font-size:12px"
                               onclick="return confirm('确定要删除 ${s.name} 吗？')">删除</a>
                        </td>
                    </tr>
                    </#list>
                <#else>
                    <tr><td colspan="7" class="empty">暂无数据</td></tr>
                </#if>
            </tbody>
        </table>
    </div>
</body>
</html>
