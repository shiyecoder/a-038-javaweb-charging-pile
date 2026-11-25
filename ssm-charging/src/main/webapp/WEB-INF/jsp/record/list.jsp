<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="充电记录"/>
</jsp:include>
<jsp:include page="../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="充电记录"/>
    <jsp:param name="currentMenu" value="/record"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:160px;" id="searchRecordCode" placeholder="记录编号">
        <select class="form-select form-select-sm" style="width:120px;" id="searchStatus">
            <option value="">全部状态</option>
            <option value="0">充电中</option>
            <option value="1">已完成</option>
            <option value="2">异常</option>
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
                    <th>记录编号</th>
                    <th>会员</th>
                    <th>充电桩</th>
                    <th>站点</th>
                    <th>开始时间</th>
                    <th>结束时间</th>
                    <th style="width:80px;">时长(分)</th>
                    <th style="width:90px;">充电量kWh</th>
                    <th style="width:80px;">充电费</th>
                    <th style="width:80px;">服务费</th>
                    <th style="width:80px;">总费用</th>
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

<!-- Record Modal -->
<div class="modal fade" id="dataModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">新增充电记录</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="dataForm">
                    <input type="hidden" id="dataId">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 记录编号</label>
                            <input type="text" class="form-control" id="recordCode" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">状态</label>
                            <select class="form-select" id="status">
                                <option value="0">充电中</option>
                                <option value="1">已完成</option>
                                <option value="2">异常</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">会员ID</label>
                            <input type="number" class="form-control" id="memberId">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">充电桩ID</label>
                            <input type="number" class="form-control" id="pileId">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">站点ID</label>
                            <input type="number" class="form-control" id="stationId">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">开始时间</label>
                            <input type="datetime-local" class="form-control" id="startTime">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">结束时间</label>
                            <input type="datetime-local" class="form-control" id="endTime">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">时长(分钟)</label>
                            <input type="number" class="form-control" id="chargeDuration" min="0">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">充电量(kWh)</label>
                            <input type="number" class="form-control" id="chargeAmount" step="0.01" min="0">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">充电费</label>
                            <input type="number" class="form-control" id="chargeFee" step="0.01" min="0">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">服务费</label>
                            <input type="number" class="form-control" id="serviceFee" step="0.01" min="0">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">总费用</label>
                            <input type="number" class="form-control" id="totalFee" step="0.01" min="0">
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

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        recordCode: $('#searchRecordCode').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/record/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="15" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    var statusBadge = '';
                    switch (r.status) {
                        case 0: statusBadge = '<span class="badge bg-primary">充电中</span>'; break;
                        case 1: statusBadge = '<span class="badge bg-success">已完成</span>'; break;
                        case 2: statusBadge = '<span class="badge bg-danger">异常</span>'; break;
                    }
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + (r.recordCode || '') + '</td>' +
                        '<td>' + (r.memberName || '') + '</td>' +
                        '<td>' + (r.pileCode || '') + '</td>' +
                        '<td>' + (r.stationName || '') + '</td>' +
                        '<td>' + formatDate(r.startTime) + '</td>' +
                        '<td>' + formatDate(r.endTime) + '</td>' +
                        '<td>' + (r.chargeDuration != null ? r.chargeDuration : '') + '</td>' +
                        '<td>' + (r.chargeAmount != null ? r.chargeAmount.toFixed(2) : '') + '</td>' +
                        '<td>' + (r.chargeFee != null ? r.chargeFee.toFixed(2) : '') + '</td>' +
                        '<td>' + (r.serviceFee != null ? r.serviceFee.toFixed(2) : '') + '</td>' +
                        '<td>' + (r.totalFee != null ? r.totalFee.toFixed(2) : '') + '</td>' +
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

function formatDateTimeLocal(d) {
    if (!d) return '';
    var dt = new Date(d);
    return dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate()) + 'T' +
           pad(dt.getHours()) + ':' + pad(dt.getMinutes());
}

function showAddModal() {
    $('#modalTitle').text('新增充电记录');
    $('#dataForm')[0].reset();
    $('#dataId').val('');
    $('#status').val('0');
    new bootstrap.Modal($('#dataModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/record/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#modalTitle').text('编辑充电记录');
            $('#dataId').val(d.id);
            $('#recordCode').val(d.recordCode);
            $('#memberId').val(d.memberId);
            $('#pileId').val(d.pileId);
            $('#stationId').val(d.stationId);
            $('#startTime').val(formatDateTimeLocal(d.startTime));
            $('#endTime').val(formatDateTimeLocal(d.endTime));
            $('#chargeDuration').val(d.chargeDuration);
            $('#chargeAmount').val(d.chargeAmount);
            $('#chargeFee').val(d.chargeFee);
            $('#serviceFee').val(d.serviceFee);
            $('#totalFee').val(d.totalFee);
            $('#status').val(d.status);
            new bootstrap.Modal($('#dataModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveData() {
    var recordCode = $('#recordCode').val().trim();
    if (!recordCode) { alert('请输入记录编号'); return; }

    var data = {
        recordCode: recordCode,
        memberId: $('#memberId').val() ? parseInt($('#memberId').val()) : null,
        pileId: $('#pileId').val() ? parseInt($('#pileId').val()) : null,
        stationId: $('#stationId').val() ? parseInt($('#stationId').val()) : null,
        startTime: $('#startTime').val() || null,
        endTime: $('#endTime').val() || null,
        chargeDuration: $('#chargeDuration').val() ? parseInt($('#chargeDuration').val()) : null,
        chargeAmount: $('#chargeAmount').val() ? parseFloat($('#chargeAmount').val()) : null,
        chargeFee: $('#chargeFee').val() ? parseFloat($('#chargeFee').val()) : null,
        serviceFee: $('#serviceFee').val() ? parseFloat($('#serviceFee').val()) : null,
        totalFee: $('#totalFee').val() ? parseFloat($('#totalFee').val()) : null,
        status: parseInt($('#status').val())
    };

    var id = $('#dataId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/record/update';
        method = 'PUT';
    } else {
        url = ctx + '/record/add';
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
    if (!confirm('确定要删除该充电记录吗？')) return;
    $.ajax({
        url: ctx + '/record/' + id,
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
        url: ctx + '/record/batch',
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
