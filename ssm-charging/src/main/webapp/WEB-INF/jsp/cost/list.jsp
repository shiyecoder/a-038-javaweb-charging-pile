<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="运营成本"/>
</jsp:include>
<jsp:include page="../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="运营成本"/>
    <jsp:param name="currentMenu" value="/cost"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="number" class="form-control form-control-sm" style="width:140px;" id="searchStationId" placeholder="站点ID">
        <select class="form-select form-select-sm" style="width:120px;" id="searchCostType">
            <option value="">全部类型</option>
            <option value="0">电费</option>
            <option value="1">维护费</option>
            <option value="2">人工费</option>
            <option value="3">租金</option>
            <option value="4">其他</option>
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
                    <th>站点</th>
                    <th>充电桩</th>
                    <th style="width:90px;">费用类型</th>
                    <th style="width:100px;">金额</th>
                    <th>费用日期</th>
                    <th>描述</th>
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

<!-- Cost Modal -->
<div class="modal fade" id="dataModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">新增运营成本</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="dataForm">
                    <input type="hidden" id="dataId">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">站点ID</label>
                            <input type="number" class="form-control" id="stationId">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">充电桩ID</label>
                            <input type="number" class="form-control" id="pileId">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 费用类型</label>
                            <select class="form-select" id="costType">
                                <option value="0">电费</option>
                                <option value="1">维护费</option>
                                <option value="2">人工费</option>
                                <option value="3">租金</option>
                                <option value="4">其他</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 金额</label>
                            <input type="number" class="form-control" id="amount" step="0.01" min="0" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 费用日期</label>
                        <input type="date" class="form-control" id="costDate" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">描述</label>
                        <textarea class="form-control" id="description" rows="3"></textarea>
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
function formatDateShort(d) {
    if (!d) return '';
    var dt = new Date(d);
    return dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate());
}

function toggleCheckAll(el) {
    $('input[name="ids"]').prop('checked', el.checked);
}

function getCostTypeBadge(costType) {
    switch (costType) {
        case 0: return '<span class="badge bg-warning text-dark">电费</span>';
        case 1: return '<span class="badge bg-info">维护费</span>';
        case 2: return '<span class="badge bg-primary">人工费</span>';
        case 3: return '<span class="badge bg-success">租金</span>';
        case 4: return '<span class="badge bg-secondary">其他</span>';
        default: return '<span class="badge bg-secondary">未知</span>';
    }
}

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        stationId: $('#searchStationId').val(),
        costType: $('#searchCostType').val()
    };
    $.ajax({
        url: ctx + '/cost/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="10" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + (r.stationName || '') + '</td>' +
                        '<td>' + (r.pileCode || '') + '</td>' +
                        '<td>' + getCostTypeBadge(r.costType) + '</td>' +
                        '<td>' + (r.amount != null ? r.amount.toFixed(2) : '0.00') + '</td>' +
                        '<td>' + formatDateShort(r.costDate) + '</td>' +
                        '<td>' + (r.description || '') + '</td>' +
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
    $('#modalTitle').text('新增运营成本');
    $('#dataForm')[0].reset();
    $('#dataId').val('');
    $('#costType').val('0');
    new bootstrap.Modal($('#dataModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/cost/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#modalTitle').text('编辑运营成本');
            $('#dataId').val(d.id);
            $('#stationId').val(d.stationId);
            $('#pileId').val(d.pileId);
            $('#costType').val(d.costType);
            $('#amount').val(d.amount);
            if (d.costDate) {
                var dt = new Date(d.costDate);
                $('#costDate').val(dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate()));
            }
            $('#description').val(d.description);
            new bootstrap.Modal($('#dataModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveData() {
    var amount = $('#amount').val();
    var costDate = $('#costDate').val();
    if (!amount) { alert('请输入金额'); return; }
    if (!costDate) { alert('请选择费用日期'); return; }

    var data = {
        stationId: $('#stationId').val() ? parseInt($('#stationId').val()) : null,
        pileId: $('#pileId').val() ? parseInt($('#pileId').val()) : null,
        costType: parseInt($('#costType').val()),
        amount: parseFloat(amount),
        costDate: costDate,
        description: $('#description').val().trim()
    };

    var id = $('#dataId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/cost/update';
        method = 'PUT';
    } else {
        url = ctx + '/cost/add';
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
    if (!confirm('确定要删除该记录吗？')) return;
    $.ajax({
        url: ctx + '/cost/' + id,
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
        url: ctx + '/cost/batch',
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
