<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../../common/header.jsp">
    <jsp:param name="pageTitle" value="用户管理"/>
</jsp:include>
<jsp:include page="../../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="用户管理"/>
    <jsp:param name="currentMenu" value="/system/user"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:160px;" id="searchUsername" placeholder="用户名">
        <input type="text" class="form-control form-control-sm" style="width:160px;" id="searchPhone" placeholder="手机号">
        <select class="form-select form-select-sm" style="width:120px;" id="searchStatus">
            <option value="">全部状态</option>
            <option value="1">正常</option>
            <option value="0">禁用</option>
        </select>
        <button class="btn btn-primary btn-sm" onclick="loadData(1)"><i class="bi bi-search me-1"></i>搜索</button>
        <button class="btn btn-success btn-sm" onclick="showAddModal()"><i class="bi bi-plus-lg me-1"></i>新增</button>
        <button class="btn btn-danger btn-sm" onclick="batchDelete()"><i class="bi bi-trash me-1"></i>批量删除</button>
    </div>

    <!-- Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle mb-0">
            <thead class="table-light">
                <tr>
                    <th style="width:40px;"><input type="checkbox" class="form-check-input" id="checkAll" onclick="toggleCheckAll(this)"></th>
                    <th style="width:60px;">ID</th>
                    <th style="width:70px;">头像</th>
                    <th>用户名</th>
                    <th>真实姓名</th>
                    <th>手机号</th>
                    <th>邮箱</th>
                    <th style="width:60px;">性别</th>
                    <th style="width:70px;">状态</th>
                    <th>创建时间</th>
                    <th style="width:200px;">操作</th>
                </tr>
            </thead>
            <tbody id="dataTable"></tbody>
        </table>
    </div>

    <!-- Pagination -->
    <div class="d-flex justify-content-between align-items-center mt-3">
        <span class="text-muted" id="totalInfo">共 0 条</span>
        <nav><ul class="pagination pagination-sm mb-0" id="pagination"></ul></nav>
    </div>
</div>

<!-- User Modal -->
<div class="modal fade" id="userModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="userModalTitle">新增用户</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="userForm">
                    <input type="hidden" id="userId">
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 用户名</label>
                        <input type="text" class="form-control" id="username" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 真实姓名</label>
                        <input type="text" class="form-control" id="realName" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">手机号</label>
                        <input type="text" class="form-control" id="phone">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">邮箱</label>
                        <input type="email" class="form-control" id="email">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">性别</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="gender" id="genderMale" value="1" checked>
                                <label class="form-check-label" for="genderMale">男</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="gender" id="genderFemale" value="0">
                                <label class="form-check-label" for="genderFemale">女</label>
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">状态</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="statusEnabled" value="1" checked>
                                <label class="form-check-label" for="statusEnabled">正常</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="statusDisabled" value="0">
                                <label class="form-check-label" for="statusDisabled">禁用</label>
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">角色</label>
                        <div id="roleCheckboxes"></div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary btn-sm" onclick="saveUser()">确定</button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../../common/footer.jsp"/>
<script>
var currentPage = 1;
var pageSize = 10;

function pad(n) { return n < 10 ? '0' + n : n; }
function formatDate(d) {
    if (!d) return '';
    var dt = new Date(d);
    return dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate()) + ' ' +
           pad(dt.getHours()) + ':' + pad(dt.getMinutes()) + ':' + pad(dt.getSeconds());
}

function toggleCheckAll(el) {
    $('input[name="ids"]').prop('checked', el.checked);
}

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        username: $('#searchUsername').val(),
        phone: $('#searchPhone').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/system/user/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="11" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    var genderText = r.gender == 1 ? '男' : (r.gender == 2 ? '女' : '未知');
                    var statusBadge = r.status == 1
                        ? '<span class="badge bg-success">正常</span>'
                        : '<span class="badge bg-danger">禁用</span>';
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + imgCell(r.avatar, 40, 40) + '</td>' +
                        '<td>' + (r.username || '') + '</td>' +
                        '<td>' + (r.realName || '') + '</td>' +
                        '<td>' + (r.phone || '') + '</td>' +
                        '<td>' + (r.email || '') + '</td>' +
                        '<td>' + genderText + '</td>' +
                        '<td>' + statusBadge + '</td>' +
                        '<td>' + formatDate(r.createTime) + '</td>' +
                        '<td>' +
                            '<button class="btn btn-primary btn-sm me-1" onclick="showEditModal(' + r.id + ')"><i class="bi bi-pencil"></i> 编辑</button>' +
                            '<button class="btn btn-warning btn-sm me-1" onclick="resetPassword(' + r.id + ')"><i class="bi bi-key"></i> 重置密码</button>' +
                            '<button class="btn btn-danger btn-sm" onclick="deleteUser(' + r.id + ')"><i class="bi bi-trash"></i> 删除</button>' +
                        '</td></tr>';
                }
            }
            $('#dataTable').html(html);
            $('#totalInfo').text('共 ' + total + ' 条');
            $('#checkAll').prop('checked', false);
            renderPagination(total, currentPage, pageSize);
        },
        error: function() { alert('请求失败，请检查网络'); }
    });
}

function renderPagination(total, pageNum, pageSize) {
    var totalPages = Math.ceil(total / pageSize);
    if (totalPages <= 1) { $('#pagination').html(''); return; }
    var html = '';
    html += '<li class="page-item ' + (pageNum <= 1 ? 'disabled' : '') + '">' +
            '<a class="page-link" href="javascript:void(0)" onclick="loadData(' + (pageNum - 1) + ')">&laquo;</a></li>';
    var start = Math.max(1, pageNum - 2);
    var end = Math.min(totalPages, pageNum + 2);
    if (start > 1) {
        html += '<li class="page-item"><a class="page-link" href="javascript:void(0)" onclick="loadData(1)">1</a></li>';
        if (start > 2) html += '<li class="page-item disabled"><span class="page-link">...</span></li>';
    }
    for (var i = start; i <= end; i++) {
        html += '<li class="page-item ' + (i === pageNum ? 'active' : '') + '">' +
                '<a class="page-link" href="javascript:void(0)" onclick="loadData(' + i + ')">' + i + '</a></li>';
    }
    if (end < totalPages) {
        if (end < totalPages - 1) html += '<li class="page-item disabled"><span class="page-link">...</span></li>';
        html += '<li class="page-item"><a class="page-link" href="javascript:void(0)" onclick="loadData(' + totalPages + ')">' + totalPages + '</a></li>';
    }
    html += '<li class="page-item ' + (pageNum >= totalPages ? 'disabled' : '') + '">' +
            '<a class="page-link" href="javascript:void(0)" onclick="loadData(' + (pageNum + 1) + ')">&raquo;</a></li>';
    $('#pagination').html(html);
}

function loadRoles() {
    $.ajax({
        url: ctx + '/system/user/roles',
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) return;
            var roles = res.data || [];
            var html = '';
            for (var i = 0; i < roles.length; i++) {
                html += '<div class="form-check form-check-inline">' +
                    '<input class="form-check-input" type="checkbox" name="roleIds" value="' + roles[i].id + '" id="role_' + roles[i].id + '">' +
                    '<label class="form-check-label" for="role_' + roles[i].id + '">' + roles[i].roleName + '</label></div>';
            }
            $('#roleCheckboxes').html(html);
        }
    });
}

function showAddModal() {
    $('#userModalTitle').text('新增用户');
    $('#userForm')[0].reset();
    $('#userId').val('');
    $('input[name="gender"][value="1"]').prop('checked', true);
    $('input[name="status"][value="1"]').prop('checked', true);
    $('input[name="roleIds"]').prop('checked', false);
    loadRoles();
    new bootstrap.Modal($('#userModal')[0]).show();
}

function showEditModal(id) {
    loadRoles();
    $.ajax({
        url: ctx + '/system/user/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#userModalTitle').text('编辑用户');
            $('#userId').val(d.id);
            $('#username').val(d.username);
            $('#realName').val(d.realName);
            $('#phone').val(d.phone);
            $('#email').val(d.email);
            $('input[name="gender"][value="' + d.gender + '"]').prop('checked', true);
            $('input[name="status"][value="' + d.status + '"]').prop('checked', true);
            setTimeout(function() {
                $('input[name="roleIds"]').prop('checked', false);
                var roleIds = d.roleIds || [];
                for (var i = 0; i < roleIds.length; i++) {
                    $('input[name="roleIds"][value="' + roleIds[i] + '"]').prop('checked', true);
                }
            }, 300);
            new bootstrap.Modal($('#userModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveUser() {
    var username = $('#username').val().trim();
    var realName = $('#realName').val().trim();
    if (!username) { alert('请输入用户名'); return; }
    if (!realName) { alert('请输入真实姓名'); return; }

    var roleIds = [];
    $('input[name="roleIds"]:checked').each(function() { roleIds.push(parseInt($(this).val())); });

    var data = {
        username: username,
        realName: realName,
        phone: $('#phone').val().trim(),
        email: $('#email').val().trim(),
        gender: parseInt($('input[name="gender"]:checked').val()),
        status: parseInt($('input[name="status"]:checked').val()),
        roleIds: roleIds
    };

    var id = $('#userId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/system/user/update';
        method = 'PUT';
    } else {
        url = ctx + '/system/user/add';
        method = 'POST';
    }

    $.ajax({
        url: url,
        type: method,
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(res) {
            if (res.code === 200) {
                bootstrap.Modal.getInstance($('#userModal')[0]).hide();
                loadData(id ? currentPage : 1);
            } else {
                alert(res.msg || '操作失败');
            }
        },
        error: function() { alert('请求失败'); }
    });
}

function deleteUser(id) {
    if (!confirm('确定要删除该用户吗？')) return;
    $.ajax({
        url: ctx + '/system/user/' + id,
        type: 'DELETE',
        success: function(res) {
            if (res.code === 200) { loadData(currentPage); }
            else { alert(res.msg || '删除失败'); }
        },
        error: function() { alert('请求失败'); }
    });
}

function batchDelete() {
    var ids = [];
    $('input[name="ids"]:checked').each(function() { ids.push(parseInt($(this).val())); });
    if (ids.length === 0) { alert('请选择要删除的记录'); return; }
    if (!confirm('确定要删除选中的 ' + ids.length + ' 条记录吗？')) return;
    $.ajax({
        url: ctx + '/system/user/batch',
        type: 'DELETE',
        contentType: 'application/json',
        data: JSON.stringify(ids),
        success: function(res) {
            if (res.code === 200) { loadData(currentPage); }
            else { alert(res.msg || '删除失败'); }
        },
        error: function() { alert('请求失败'); }
    });
}

function resetPassword(id) {
    if (!confirm('确定要重置该用户的密码吗？')) return;
    $.ajax({
        url: ctx + '/system/user/resetPassword/' + id,
        type: 'PUT',
        success: function(res) {
            if (res.code === 200) { alert('密码已重置'); }
            else { alert(res.msg || '重置失败'); }
        },
        error: function() { alert('请求失败'); }
    });
}

$(function() {
    loadData(1);
});
</script>
</body>
</html>
