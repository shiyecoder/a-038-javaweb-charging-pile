<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../../common/header.jsp">
    <jsp:param name="pageTitle" value="维修工单"/>
</jsp:include>
<jsp:include page="../../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="维修工单"/>
    <jsp:param name="currentMenu" value="/operation/repair"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:150px;" id="searchOrderCode" placeholder="工单编号">
        <select class="form-select form-select-sm" style="width:120px;" id="searchStatus">
            <option value="">全部状态</option>
            <option value="0">待分配</option>
            <option value="1">已分配</option>
            <option value="2">维修中</option>
            <option value="3">已完成</option>
            <option value="4">已关闭</option>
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
                    <th>工单编号</th>
                    <th>故障编号</th>
                    <th>充电桩</th>
                    <th>站点</th>
                    <th>维修人员</th>
                    <th>预计时间</th>
                    <th>实际开始</th>
                    <th>实际结束</th>
                    <th style="width:80px;">费用</th>
                    <th style="width:80px;">状态</th>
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

<!-- Modal -->
<div class="modal fade" id="dataModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">新增维修工单</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="dataForm">
                    <input type="hidden" id="dataId">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 工单编号</label>
                            <input type="text" class="form-control" id="orderCode" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">故障ID</label>
                            <input type="number" class="form-control" id="faultId">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">充电桩ID</label>
                            <input type="number" class="form-control" id="pileId">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">站点ID</label>
                            <input type="number" class="form-control" id="stationId">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">维修人员ID</label>
                            <input type="number" class="form-control" id="repairUserId">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">维修人员姓名</label>
                            <input type="text" class="form-control" id="repairUserName">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">维修描述</label>
                        <textarea class="form-control" id="description" rows="2"></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">维修结果</label>
                        <textarea class="form-control" id="repairResult" rows="2"></textarea>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">预计时间</label>
                            <input type="datetime-local" class="form-control" id="estimatedTime">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">实际开始</label>
                            <input type="datetime-local" class="form-control" id="actualStartTime">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">实际结束</label>
                            <input type="datetime-local" class="form-control" id="actualEndTime">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">费用</label>
                            <input type="number" class="form-control" id="cost" step="0.01">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">状态</label>
                            <select class="form-select" id="status">
                                <option value="0">待分配</option>
                                <option value="1">已分配</option>
                                <option value="2">维修中</option>
                                <option value="3">已完成</option>
                                <option value="4">已关闭</option>
                            </select>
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
function formatDateTimeLocal(d) {
    if (!d) return '';
    var dt = new Date(d);
    return dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate()) + 'T' +
           pad(dt.getHours()) + ':' + pad(dt.getMinutes());
}

function toggleCheckAll(el) {
    $('input[name="ids"]').prop('checked', el.checked);
}

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        orderCode: $('#searchOrderCode').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/operation/repair/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="13" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    var statusBadge = '';
                    switch (r.status) {
                        case 0: statusBadge = '<span class="badge bg-warning">待分配</span>'; break;
                        case 1: statusBadge = '<span class="badge bg-primary">已分配</span>'; break;
                        case 2: statusBadge = '<span class="badge bg-orange" style="background-color:#fd7e14!important;">维修中</span>'; break;
                        case 3: statusBadge = '<span class="badge bg-success">已完成</span>'; break;
                        case 4: statusBadge = '<span class="badge bg-secondary">已关闭</span>'; break;
                    }
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + (r.orderCode || '') + '</td>' +
                        '<td>' + (r.faultReportCode || '') + '</td>' +
                        '<td>' + (r.pileCode || '') + '</td>' +
                        '<td>' + (r.stationName || '') + '</td>' +
                        '<td>' + (r.repairUserName || '') + '</td>' +
                        '<td>' + formatDate(r.estimatedTime) + '</td>' +
                        '<td>' + formatDate(r.actualStartTime) + '</td>' +
                        '<td>' + formatDate(r.actualEndTime) + '</td>' +
                        '<td>' + (r.cost != null ? r.cost : '') + '</td>' +
                        '<td>' + statusBadge + '</td>' +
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
    $('#modalTitle').text('新增维修工单');
    $('#dataForm')[0].reset();
    $('#dataId').val('');
    $('#status').val('0');
    new bootstrap.Modal($('#dataModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/operation/repair/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#modalTitle').text('编辑维修工单');
            $('#dataId').val(d.id);
            $('#orderCode').val(d.orderCode);
            $('#faultId').val(d.faultId);
            $('#pileId').val(d.pileId);
            $('#stationId').val(d.stationId);
            $('#repairUserId').val(d.repairUserId);
            $('#repairUserName').val(d.repairUserName);
            $('#description').val(d.description);
            $('#repairResult').val(d.repairResult);
            $('#estimatedTime').val(formatDateTimeLocal(d.estimatedTime));
            $('#actualStartTime').val(formatDateTimeLocal(d.actualStartTime));
            $('#actualEndTime').val(formatDateTimeLocal(d.actualEndTime));
            $('#cost').val(d.cost);
            $('#status').val(d.status);
            new bootstrap.Modal($('#dataModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveData() {
    var orderCode = $('#orderCode').val().trim();
    if (!orderCode) { alert('请输入工单编号'); return; }

    var data = {
        orderCode: orderCode,
        faultId: $('#faultId').val() ? parseInt($('#faultId').val()) : null,
        pileId: $('#pileId').val() ? parseInt($('#pileId').val()) : null,
        stationId: $('#stationId').val() ? parseInt($('#stationId').val()) : null,
        repairUserId: $('#repairUserId').val() ? parseInt($('#repairUserId').val()) : null,
        repairUserName: $('#repairUserName').val().trim(),
        description: $('#description').val().trim(),
        repairResult: $('#repairResult').val().trim(),
        estimatedTime: $('#estimatedTime').val() || null,
        actualStartTime: $('#actualStartTime').val() || null,
        actualEndTime: $('#actualEndTime').val() || null,
        cost: $('#cost').val() ? parseFloat($('#cost').val()) : null,
        status: parseInt($('#status').val())
    };

    var id = $('#dataId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/operation/repair/update';
        method = 'PUT';
    } else {
        url = ctx + '/operation/repair/add';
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
    if (!confirm('确定要删除该维修工单吗？')) return;
    $.ajax({
        url: ctx + '/operation/repair/' + id,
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
        url: ctx + '/operation/repair/batch',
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
