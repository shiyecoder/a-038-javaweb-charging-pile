<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../../common/header.jsp">
    <jsp:param name="pageTitle" value="角色管理"/>
</jsp:include>
<jsp:include page="../../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="角色管理"/>
    <jsp:param name="currentMenu" value="/system/role"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:160px;" id="searchRoleName" placeholder="角色名称">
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
                    <th>角色名称</th>
                    <th>角色标识</th>
                    <th>描述</th>
                    <th style="width:70px;">状态</th>
                    <th>创建时间</th>
                    <th style="width:220px;">操作</th>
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

<!-- Role Modal -->
<div class="modal fade" id="roleModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="roleModalTitle">新增角色</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="roleForm">
                    <input type="hidden" id="roleId">
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 角色名称</label>
                        <input type="text" class="form-control" id="roleName" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 角色标识</label>
                        <input type="text" class="form-control" id="roleKey" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">描述</label>
                        <textarea class="form-control" id="description" rows="3"></textarea>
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
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary btn-sm" onclick="saveRole()">确定</button>
            </div>
        </div>
    </div>
</div>

<!-- Permission Modal -->
<div class="modal fade" id="permModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">分配权限</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" style="max-height:450px;overflow-y:auto;">
                <input type="hidden" id="permRoleId">
                <div id="menuTreeContainer"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary btn-sm" onclick="savePermissions()">确定</button>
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
        roleName: $('#searchRoleName').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/system/role/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="8" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    var statusBadge = r.status == 1
                        ? '<span class="badge bg-success">正常</span>'
                        : '<span class="badge bg-danger">禁用</span>';
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + (r.roleName || '') + '</td>' +
                        '<td><code>' + (r.roleKey || '') + '</code></td>' +
                        '<td>' + (r.description || '') + '</td>' +
                        '<td>' + statusBadge + '</td>' +
                        '<td>' + formatDate(r.createTime) + '</td>' +
                        '<td>' +
                            '<button class="btn btn-primary btn-sm me-1" onclick="showEditModal(' + r.id + ')"><i class="bi bi-pencil"></i> 编辑</button>' +
                            '<button class="btn btn-warning btn-sm me-1" onclick="showPermModal(' + r.id + ')"><i class="bi bi-shield-check"></i> 权限</button>' +
                            '<button class="btn btn-danger btn-sm" onclick="deleteRole(' + r.id + ')"><i class="bi bi-trash"></i> 删除</button>' +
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

function showAddModal() {
    $('#roleModalTitle').text('新增角色');
    $('#roleForm')[0].reset();
    $('#roleId').val('');
    $('input[name="status"][value="1"]').prop('checked', true);
    new bootstrap.Modal($('#roleModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/system/role/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#roleModalTitle').text('编辑角色');
            $('#roleId').val(d.id);
            $('#roleName').val(d.roleName);
            $('#roleKey').val(d.roleKey);
            $('#description').val(d.description);
            $('input[name="status"][value="' + d.status + '"]').prop('checked', true);
            new bootstrap.Modal($('#roleModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveRole() {
    var roleName = $('#roleName').val().trim();
    var roleKey = $('#roleKey').val().trim();
    if (!roleName) { alert('请输入角色名称'); return; }
    if (!roleKey) { alert('请输入角色标识'); return; }

    var data = {
        roleName: roleName,
        roleKey: roleKey,
        description: $('#description').val().trim(),
        status: parseInt($('input[name="status"]:checked').val())
    };

    var id = $('#roleId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/system/role/update';
        method = 'PUT';
    } else {
        url = ctx + '/system/role/add';
        method = 'POST';
    }

    $.ajax({
        url: url,
        type: method,
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(res) {
            if (res.code === 200) {
                bootstrap.Modal.getInstance($('#roleModal')[0]).hide();
                loadData(id ? currentPage : 1);
            } else {
                alert(res.msg || '操作失败');
            }
        },
        error: function() { alert('请求失败'); }
    });
}

function deleteRole(id) {
    if (!confirm('确定要删除该角色吗？')) return;
    $.ajax({
        url: ctx + '/system/role/' + id,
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
        url: ctx + '/system/role/batch',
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

/* ===== Permission Assignment ===== */
function showPermModal(roleId) {
    $('#permRoleId').val(roleId);
    $('#menuTreeContainer').html('<div class="text-center text-muted py-3">加载中...</div>');
    new bootstrap.Modal($('#permModal')[0]).show();

    $.ajax({
        url: ctx + '/system/role/menuTree',
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载菜单失败'); return; }
            var menus = res.data || [];
            $.ajax({
                url: ctx + '/system/role/' + roleId + '/menuIds',
                type: 'GET',
                success: function(res2) {
                    var checkedIds = (res2.code === 200 ? res2.data : []) || [];
                    $('#menuTreeContainer').html('');
                    renderMenuTree(menus, $('#menuTreeContainer'), checkedIds, 0);
                },
                error: function() { alert('加载已选权限失败'); }
            });
        },
        error: function() { alert('加载菜单树失败'); }
    });
}

function renderMenuTree(menus, container, checkedIds, level) {
    for (var i = 0; i < menus.length; i++) {
        var m = menus[i];
        var isChecked = checkedIds.indexOf(m.id) !== -1;
        var div = $('<div style="padding-left:' + (level * 24) + 'px;"></div>');
        var cb = $('<div class="form-check py-1">' +
            '<input class="form-check-input menu-cb" type="checkbox" value="' + m.id + '" id="menu_' + m.id + '"' +
            ' data-parent="' + (m.parentId || 0) + '"' +
            (isChecked ? ' checked' : '') + '>' +
            '<label class="form-check-label" for="menu_' + m.id + '">' + m.menuName + '</label></div>');
        div.append(cb);
        container.append(div);
        if (m.children && m.children.length > 0) {
            renderMenuTree(m.children, container, checkedIds, level + 1);
        }
    }
    if (level === 0) {
        container.off('change', '.menu-cb').on('change', '.menu-cb', function() {
            var id = $(this).val();
            var checked = $(this).is(':checked');
            checkChildren(container, id, checked);
            updateParentState(container, $(this).data('parent'));
        });
    }
}

function checkChildren(container, parentId, checked) {
    container.find('.menu-cb[data-parent="' + parentId + '"]').each(function() {
        $(this).prop('checked', checked);
        checkChildren(container, $(this).val(), checked);
    });
}

function updateParentState(container, parentId) {
    if (!parentId || parentId == 0) return;
    var parentCb = container.find('.menu-cb[value="' + parentId + '"]');
    if (parentCb.length === 0) return;
    var children = container.find('.menu-cb[data-parent="' + parentId + '"]');
    var allChecked = children.length > 0 && children.filter(':checked').length === children.length;
    var someChecked = children.filter(':checked').length > 0;
    parentCb.prop('checked', someChecked);
    parentCb.prop('indeterminate', someChecked && !allChecked);
    updateParentState(container, parentCb.data('parent'));
}

function savePermissions() {
    var roleId = $('#permRoleId').val();
    var menuIds = [];
    $('#menuTreeContainer .menu-cb:checked').each(function() { menuIds.push(parseInt($(this).val())); });
    $.ajax({
        url: ctx + '/system/role/' + roleId + '/assignMenus',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(menuIds),
        success: function(res) {
            if (res.code === 200) {
                bootstrap.Modal.getInstance($('#permModal')[0]).hide();
                alert('权限分配成功');
            } else {
                alert(res.msg || '分配失败');
            }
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
