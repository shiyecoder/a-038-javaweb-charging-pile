<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../../common/header.jsp">
    <jsp:param name="pageTitle" value="菜单管理"/>
</jsp:include>
<jsp:include page="../../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="菜单管理"/>
    <jsp:param name="currentMenu" value="/system/menu"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:160px;" id="searchMenuName" placeholder="菜单名称">
        <button class="btn btn-primary btn-sm" onclick="loadData()"><i class="bi bi-search me-1"></i>搜索</button>
        <button class="btn btn-success btn-sm" onclick="showAddModal(0)"><i class="bi bi-plus-lg me-1"></i>新增</button>
        <button class="btn btn-outline-secondary btn-sm" onclick="expandAll()"><i class="bi bi-arrows-expand me-1"></i>展开全部</button>
        <button class="btn btn-outline-secondary btn-sm" onclick="collapseAll()"><i class="bi bi-arrows-collapse me-1"></i>折叠全部</button>
    </div>

    <!-- Tree Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle mb-0">
            <thead class="table-light">
                <tr>
                    <th style="min-width:220px;">菜单名称</th>
                    <th style="width:60px;">图标</th>
                    <th style="width:60px;">排序</th>
                    <th>路径</th>
                    <th>组件</th>
                    <th style="width:70px;">类型</th>
                    <th style="width:60px;">可见</th>
                    <th style="width:60px;">状态</th>
                    <th style="width:200px;">操作</th>
                </tr>
            </thead>
            <tbody id="dataTable"></tbody>
        </table>
    </div>
</div>

<!-- Menu Modal -->
<div class="modal fade" id="menuModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="menuModalTitle">新增菜单</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="menuForm">
                    <input type="hidden" id="menuId">
                    <div class="mb-3">
                        <label class="form-label">上级菜单</label>
                        <select class="form-select" id="parentId">
                            <option value="0">顶级菜单</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 菜单名称</label>
                        <input type="text" class="form-control" id="menuName" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">菜单类型</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="menuType" id="menuTypeDir" value="0" checked onchange="onMenuTypeChange()">
                                <label class="form-check-label" for="menuTypeDir">目录</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="menuType" id="menuTypeMenu" value="1" onchange="onMenuTypeChange()">
                                <label class="form-check-label" for="menuTypeMenu">菜单</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="menuType" id="menuTypeBtn" value="2" onchange="onMenuTypeChange()">
                                <label class="form-check-label" for="menuTypeBtn">按钮</label>
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">排序</label>
                        <input type="number" class="form-control" id="orderNum" value="0" min="0">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">路径</label>
                        <input type="text" class="form-control" id="path">
                    </div>
                    <div class="mb-3" id="componentGroup">
                        <label class="form-label">组件</label>
                        <input type="text" class="form-control" id="component">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">图标</label>
                        <input type="text" class="form-control" id="icon" placeholder="Bootstrap Icons 类名，如 house-door">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">可见</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="visible" id="visibleShow" value="1" checked>
                                <label class="form-check-label" for="visibleShow">显示</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="visible" id="visibleHide" value="0">
                                <label class="form-check-label" for="visibleHide">隐藏</label>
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
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary btn-sm" onclick="saveMenu()">确定</button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../../common/footer.jsp"/>
<script>
var allMenus = [];
var treeData = [];
var expandedIds = {};

function pad(n) { return n < 10 ? '0' + n : n; }
function formatDate(d) {
    if (!d) return '';
    var dt = new Date(d);
    return dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate()) + ' ' +
           pad(dt.getHours()) + ':' + pad(dt.getMinutes()) + ':' + pad(dt.getSeconds());
}

function buildTree(list, parentId) {
    var children = [];
    for (var i = 0; i < list.length; i++) {
        if ((list[i].parentId || 0) == parentId) {
            var node = $.extend({}, list[i]);
            node.children = buildTree(list, node.id);
            children.push(node);
        }
    }
    children.sort(function(a, b) { return (a.orderNum || 0) - (b.orderNum || 0); });
    return children;
}

function flattenTree(nodes, level) {
    var result = [];
    for (var i = 0; i < nodes.length; i++) {
        var n = nodes[i];
        n._level = level;
        n._hasChildren = n.children && n.children.length > 0;
        result.push(n);
        if (n._hasChildren) {
            result = result.concat(flattenTree(n.children, level + 1));
        }
    }
    return result;
}

function loadData() {
    var searchName = $('#searchMenuName').val().trim();
    $.ajax({
        url: ctx + '/system/menu/data',
        type: 'GET',
        data: searchName ? { menuName: searchName } : {},
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            allMenus = res.data || [];
            treeData = buildTree(allMenus, 0);
            renderTreeTable();
            buildParentSelect();
        },
        error: function() { alert('请求失败，请检查网络'); }
    });
}

function renderTreeTable() {
    var flat = flattenTree(treeData, 0);
    var html = '';
    if (flat.length === 0) {
        html = '<tr><td colspan="9" class="text-center text-muted py-4">暂无数据</td></tr>';
    } else {
        for (var i = 0; i < flat.length; i++) {
            var r = flat[i];
            var parentId = r.parentId || 0;
            var isVisible = r._level === 0 || expandedIds[parentId];
            var expanded = expandedIds[r.id];

            var indent = r._level * 20;
            var toggleIcon = '';
            if (r._hasChildren) {
                toggleIcon = '<i class="bi ' + (expanded ? 'bi-dash-square' : 'bi-plus-square') +
                    ' me-1 text-muted" style="cursor:pointer;" onclick="toggleRow(' + r.id + ')"></i>';
            } else {
                toggleIcon = '<i class="bi bi-dot me-1 text-muted"></i>';
            }

            var typeBadge = '';
            if (r.menuType == 0) typeBadge = '<span class="badge bg-primary">目录</span>';
            else if (r.menuType == 1) typeBadge = '<span class="badge bg-success">菜单</span>';
            else typeBadge = '<span class="badge bg-warning text-dark">按钮</span>';

            var visibleBadge = r.visible == 1
                ? '<span class="badge bg-success">显示</span>'
                : '<span class="badge bg-secondary">隐藏</span>';
            var statusBadge = r.status == 1
                ? '<span class="badge bg-success">正常</span>'
                : '<span class="badge bg-danger">禁用</span>';

            html += '<tr data-id="' + r.id + '" data-parent-id="' + parentId + '" data-level="' + r._level + '"' +
                    ' style="' + (isVisible ? '' : 'display:none;') + '">' +
                '<td><span style="padding-left:' + indent + 'px;display:inline-flex;align-items:center;">' +
                    toggleIcon + (r.menuName || '') + '</span></td>' +
                '<td>' + (r.icon ? '<i class="bi bi-' + r.icon + '"></i>' : '') + '</td>' +
                '<td>' + (r.orderNum != null ? r.orderNum : '') + '</td>' +
                '<td>' + (r.path || '') + '</td>' +
                '<td>' + (r.component || '') + '</td>' +
                '<td>' + typeBadge + '</td>' +
                '<td>' + visibleBadge + '</td>' +
                '<td>' + statusBadge + '</td>' +
                '<td>' +
                    '<button class="btn btn-success btn-sm me-1" onclick="showAddModal(' + r.id + ')" title="新增子菜单"><i class="bi bi-plus"></i></button>' +
                    '<button class="btn btn-primary btn-sm me-1" onclick="showEditModal(' + r.id + ')" title="编辑"><i class="bi bi-pencil"></i></button>' +
                    '<button class="btn btn-danger btn-sm" onclick="deleteMenu(' + r.id + ')" title="删除"><i class="bi bi-trash"></i></button>' +
                '</td></tr>';
        }
    }
    $('#dataTable').html(html);
}

function toggleRow(id) {
    if (expandedIds[id]) {
        delete expandedIds[id];
        collapseChildren(id);
    } else {
        expandedIds[id] = true;
        $('tr[data-parent-id="' + id + '"]').show();
    }
    renderTreeTable();
}

function collapseChildren(id) {
    $('tr[data-parent-id="' + id + '"]').each(function() {
        var childId = $(this).data('id');
        delete expandedIds[childId];
        collapseChildren(childId);
    });
}

function expandAll() {
    var flat = flattenTree(treeData, 0);
    for (var i = 0; i < flat.length; i++) {
        if (flat[i]._hasChildren) expandedIds[flat[i].id] = true;
    }
    renderTreeTable();
}

function collapseAll() {
    expandedIds = {};
    renderTreeTable();
}

function buildParentSelect() {
    var html = '<option value="0">顶级菜单</option>';
    function addOptions(nodes, prefix) {
        for (var i = 0; i < nodes.length; i++) {
            var n = nodes[i];
            if (n.menuType != 2) {
                html += '<option value="' + n.id + '">' + prefix + n.menuName + '</option>';
                if (n.children && n.children.length > 0) {
                    addOptions(n.children, prefix + '　');
                }
            }
        }
    }
    addOptions(treeData, '');
    $('#parentId').html(html);
}

function onMenuTypeChange() {
    var val = $('input[name="menuType"]:checked').val();
    if (val == '1') {
        $('#componentGroup').show();
    } else {
        $('#componentGroup').hide();
        $('#component').val('');
    }
}

function showAddModal(parentId) {
    $('#menuModalTitle').text('新增菜单');
    $('#menuForm')[0].reset();
    $('#menuId').val('');
    $('#parentId').val(parentId || 0);
    $('input[name="menuType"][value="0"]').prop('checked', true);
    $('input[name="visible"][value="1"]').prop('checked', true);
    $('input[name="status"][value="1"]').prop('checked', true);
    $('#orderNum').val(0);
    onMenuTypeChange();
    new bootstrap.Modal($('#menuModal')[0]).show();
}

function showEditModal(id) {
    var menu = null;
    for (var i = 0; i < allMenus.length; i++) {
        if (allMenus[i].id == id) { menu = allMenus[i]; break; }
    }
    if (!menu) { alert('未找到菜单数据'); return; }

    $('#menuModalTitle').text('编辑菜单');
    $('#menuId').val(menu.id);
    $('#parentId').val(menu.parentId || 0);
    $('#menuName').val(menu.menuName);
    $('input[name="menuType"][value="' + menu.menuType + '"]').prop('checked', true);
    $('#orderNum').val(menu.orderNum);
    $('#path').val(menu.path);
    $('#component').val(menu.component);
    $('#icon').val(menu.icon);
    $('input[name="visible"][value="' + menu.visible + '"]').prop('checked', true);
    $('input[name="status"][value="' + menu.status + '"]').prop('checked', true);
    onMenuTypeChange();
    new bootstrap.Modal($('#menuModal')[0]).show();
}

function saveMenu() {
    var menuName = $('#menuName').val().trim();
    if (!menuName) { alert('请输入菜单名称'); return; }

    var data = {
        parentId: parseInt($('#parentId').val()),
        menuName: menuName,
        menuType: parseInt($('input[name="menuType"]:checked').val()),
        orderNum: parseInt($('#orderNum').val()) || 0,
        path: $('#path').val().trim(),
        component: $('#component').val().trim(),
        icon: $('#icon').val().trim(),
        visible: parseInt($('input[name="visible"]:checked').val()),
        status: parseInt($('input[name="status"]:checked').val())
    };

    var id = $('#menuId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/system/menu/update';
        method = 'PUT';
    } else {
        url = ctx + '/system/menu/add';
        method = 'POST';
    }

    $.ajax({
        url: url,
        type: method,
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(res) {
            if (res.code === 200) {
                bootstrap.Modal.getInstance($('#menuModal')[0]).hide();
                loadData();
            } else {
                alert(res.msg || '操作失败');
            }
        },
        error: function() { alert('请求失败'); }
    });
}

function deleteMenu(id) {
    var hasChildren = false;
    for (var i = 0; i < allMenus.length; i++) {
        if (allMenus[i].parentId == id) { hasChildren = true; break; }
    }
    if (hasChildren) {
        if (!confirm('该菜单包含子菜单，确定要一并删除吗？')) return;
    } else {
        if (!confirm('确定要删除该菜单吗？')) return;
    }
    $.ajax({
        url: ctx + '/system/menu/' + id,
        type: 'DELETE',
        success: function(res) {
            if (res.code === 200) { loadData(); }
            else { alert(res.msg || '删除失败'); }
        },
        error: function() { alert('请求失败'); }
    });
}

$(function() {
    loadData();
});
</script>
</body>
</html>
