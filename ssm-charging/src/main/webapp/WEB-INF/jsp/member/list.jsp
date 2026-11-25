<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="会员管理"/>
</jsp:include>
<jsp:include page="../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="会员管理"/>
    <jsp:param name="currentMenu" value="/member"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:140px;" id="searchMemberName" placeholder="会员名称">
        <input type="text" class="form-control form-control-sm" style="width:140px;" id="searchPhone" placeholder="手机号">
        <select class="form-select form-select-sm" style="width:120px;" id="searchMemberLevel">
            <option value="">全部等级</option>
            <option value="1">普通</option>
            <option value="2">白银</option>
            <option value="3">黄金</option>
            <option value="4">钻石</option>
        </select>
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
                    <th>会员名称</th>
                    <th>手机号</th>
                    <th>邮箱</th>
                    <th style="width:80px;">等级</th>
                    <th style="width:80px;">积分</th>
                    <th style="width:90px;">余额</th>
                    <th style="width:110px;">累计充电金额</th>
                    <th style="width:110px;">累计充电次数</th>
                    <th style="width:70px;">状态</th>
                    <th>创建时间</th>
                    <th style="width:140px;">操作</th>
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

<!-- Member Modal -->
<div class="modal fade" id="dataModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">新增会员</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="dataForm">
                    <input type="hidden" id="dataId">
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 会员名称</label>
                        <input type="text" class="form-control" id="memberName" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 手机号</label>
                        <input type="text" class="form-control" id="phone" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">邮箱</label>
                        <input type="email" class="form-control" id="email">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">头像</label>
                        <div class="d-flex align-items-center gap-2">
                            <div id="avatarPreview" onclick="document.getElementById('avatarFile').click()"
                                 style="width:64px;height:64px;border-radius:50%;border:1px dashed #ced4da;overflow:hidden;display:flex;align-items:center;justify-content:center;background:#f8f9fa;cursor:pointer;">
                                <span class="text-muted small">上传</span>
                            </div>
                            <div>
                                <input type="hidden" id="avatar">
                                <input type="file" id="avatarFile" accept="image/*" style="display:none;"
                                       onchange="pickImage(this,'avatar','avatarPreview')">
                                <button type="button" class="btn btn-outline-primary btn-sm"
                                        onclick="document.getElementById('avatarFile').click()">选择头像</button>
                                <button type="button" class="btn btn-outline-secondary btn-sm"
                                        onclick="renderFormImage('avatar','avatarPreview','')">清除</button>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">等级</label>
                            <select class="form-select" id="memberLevel">
                                <option value="1">普通</option>
                                <option value="2">白银</option>
                                <option value="3">黄金</option>
                                <option value="4">钻石</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">状态</label>
                            <select class="form-select" id="status">
                                <option value="1">正常</option>
                                <option value="0">禁用</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">积分</label>
                            <input type="number" class="form-control" id="points" min="0">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">余额</label>
                            <input type="number" class="form-control" id="balance" step="0.01" min="0">
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary btn-sm" onclick="saveData()">确定</button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp"/>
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

function getLevelBadge(level) {
    switch (level) {
        case 1: return '<span class="badge bg-secondary">普通</span>';
        case 2: return '<span class="badge bg-light text-dark border">白银</span>';
        case 3: return '<span class="badge bg-warning text-dark">黄金</span>';
        case 4: return '<span class="badge bg-info">钻石</span>';
        default: return '<span class="badge bg-secondary">普通</span>';
    }
}

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        memberName: $('#searchMemberName').val(),
        phone: $('#searchPhone').val(),
        memberLevel: $('#searchMemberLevel').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/member/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="14" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    var statusBadge = r.status == 1
                        ? '<span class="badge bg-success">正常</span>'
                        : '<span class="badge bg-danger">禁用</span>';
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + imgCell(r.avatar, 40, 40) + '</td>' +
                        '<td>' + (r.memberName || '') + '</td>' +
                        '<td>' + (r.phone || '') + '</td>' +
                        '<td>' + (r.email || '') + '</td>' +
                        '<td>' + getLevelBadge(r.memberLevel) + '</td>' +
                        '<td>' + (r.points != null ? r.points : 0) + '</td>' +
                        '<td>' + (r.balance != null ? r.balance.toFixed(2) : '0.00') + '</td>' +
                        '<td>' + (r.totalChargeAmount != null ? r.totalChargeAmount.toFixed(2) : '0.00') + '</td>' +
                        '<td>' + (r.totalChargeTimes != null ? r.totalChargeTimes : 0) + '</td>' +
                        '<td>' + statusBadge + '</td>' +
                        '<td>' + formatDate(r.createTime) + '</td>' +
                        '<td>' +
                            '<button class="btn btn-primary btn-sm me-1" onclick="showEditModal(' + r.id + ')"><i class="bi bi-pencil"></i> 编辑</button>' +
                            '<button class="btn btn-danger btn-sm" onclick="deleteData(' + r.id + ')"><i class="bi bi-trash"></i> 删除</button>' +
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
    $('#modalTitle').text('新增会员');
    $('#dataForm')[0].reset();
    $('#dataId').val('');
    $('#memberLevel').val('1');
    $('#status').val('1');
    renderFormImage('avatar', 'avatarPreview', '');
    new bootstrap.Modal($('#dataModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/member/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#modalTitle').text('编辑会员');
            $('#dataId').val(d.id);
            $('#memberName').val(d.memberName);
            $('#phone').val(d.phone);
            $('#email').val(d.email);
            renderFormImage('avatar', 'avatarPreview', d.avatar);
            $('#memberLevel').val(d.memberLevel);
            $('#points').val(d.points);
            $('#balance').val(d.balance);
            $('#status').val(d.status);
            new bootstrap.Modal($('#dataModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveData() {
    var memberName = $('#memberName').val().trim();
    var phone = $('#phone').val().trim();
    if (!memberName) { alert('请输入会员名称'); return; }
    if (!phone) { alert('请输入手机号'); return; }

    var data = {
        memberName: memberName,
        phone: phone,
        email: $('#email').val().trim(),
        avatar: $('#avatar').val(),
        memberLevel: parseInt($('#memberLevel').val()),
        points: $('#points').val() ? parseInt($('#points').val()) : 0,
        balance: $('#balance').val() ? parseFloat($('#balance').val()) : 0,
        status: parseInt($('#status').val())
    };

    var id = $('#dataId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/member/update';
        method = 'PUT';
    } else {
        url = ctx + '/member/add';
        method = 'POST';
    }

    $.ajax({
        url: url,
        type: method,
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(res) {
            if (res.code === 200) {
                bootstrap.Modal.getInstance($('#dataModal')[0]).hide();
                loadData(id ? currentPage : 1);
            } else {
                alert(res.msg || '操作失败');
            }
        },
        error: function() { alert('请求失败'); }
    });
}

function deleteData(id) {
    if (!confirm('确定要删除该会员吗？')) return;
    $.ajax({
        url: ctx + '/member/' + id,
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
        url: ctx + '/member/batch',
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

$(function() {
    loadData(1);
});
</script>
</body>
</html>
