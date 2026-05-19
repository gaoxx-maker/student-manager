<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑学生</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family: 'Microsoft YaHei', Arial, sans-serif; background: #f0f2f5; }
        .header { background: #1890ff; color: #fff; padding: 18px 30px; font-size: 20px; }
        .container { width: 500px; margin: 40px auto; background: #fff; padding: 30px;
                     border-radius: 6px; box-shadow: 0 1px 4px rgba(0,0,0,0.1); }
        h2 { margin-bottom: 24px; color: #333; }
        .form-group { margin-bottom: 16px; }
        label { display: block; margin-bottom: 6px; font-weight: 600; color: #555; }
        input, select { width: 100%; padding: 8px 12px; border: 1px solid #d9d9d9;
                        border-radius: 4px; font-size: 14px; }
        input:focus, select:focus { border-color: #1890ff; outline: none; }
        .btn-row { margin-top: 24px; display: flex; gap: 12px; }
        .btn { padding: 10px 24px; border: none; border-radius: 4px; cursor: pointer;
               font-size: 14px; text-decoration: none; }
        .btn-blue { background: #1890ff; color: #fff; }
        .btn-gray { background: #d9d9d9; color: #333; }
        .btn:hover { opacity: 0.85; }
    </style>
</head>
<body>
    <div class="header">📚 学生管理系统</div>
    <div class="container">
        <h2>编辑学生</h2>
        <form action="/student-manager/student/update" method="post">
            <input type="hidden" name="id" value="${student.id}">
            <div class="form-group">
                <label>姓名</label>
                <input type="text" name="name" value="${student.name}" required>
            </div>
            <div class="form-group">
                <label>性别</label>
                <select name="gender">
                    <option value="男" <#if student.gender == '男'>selected</#if>>男</option>
                    <option value="女" <#if student.gender == '女'>selected</#if>>女</option>
                </select>
            </div>
            <div class="form-group">
                <label>年龄</label>
                <input type="number" name="age" value="${student.age}" required min="1" max="100">
            </div>
            <div class="form-group">
                <label>专业</label>
                <input type="text" name="major" value="${student.major}" required>
            </div>
            <div class="form-group">
                <label>电话</label>
                <input type="text" name="phone" value="${student.phone}" required>
            </div>
            <div class="btn-row">
                <button type="submit" class="btn btn-blue">保存修改</button>
                <a href="/student-manager/student/list" class="btn btn-gray">取消</a>
            </div>
        </form>
    </div>
</body>
</html>
