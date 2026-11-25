<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="充电桩管理"/>
</jsp:include>
<jsp:include page="../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="充电桩管理"/>
    <jsp:param name="currentMenu" value="/pile"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:140px;" id="searchPileCode" placeholder="桩编号">
        <select class="form-select form-select-sm" style="width:140px;" id="searchStationId">
            <option value="">全部站点</option>
        </select>
        <select class="form-select form-select-sm" style="width:120px;" id="searchPileType">
            <option value="">全部类型</option>
            <option value="1">快充</option>
            <option value="2">慢充</option>
        </select>
        <select class="form-select form-select-sm" style="width:120px;" id="searchStatus">
            <option value="">全部状态</option>
            <option value="0">离线</option>
            <option value="1">空闲</option>
            <option value="2">使用中</option>
            <option value="3">故障</option>
            <option value="4">维护中</option>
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
                    <th style="width:90px;">桩图片</th>
                    <th>桩编号</th>
                    <th>桩名称</th>
                    <th>所属站点</th>
                    <th style="width:70px;">类型</th>
                    <th style="width:80px;">功率kW</th>
                    <th style="width:80px;">电压V</th>
                    <th style="width:100px;">单价元/kWh</th>
                    <th style="width:80px;">状态</th>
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

<!-- Pile Modal -->
<div class="modal fade" id="dataModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">新增充电桩</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="dataForm">
                    <input type="hidden" id="dataId">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 桩编号</label>
                            <input type="text" class="form-control" id="pileCode" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 桩名称</label>
                            <input type="text" class="form-control" id="pileName" required>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">所属站点</label>
                            <select class="form-select" id="stationId">
                                <option value="">请选择站点</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">类型</label>
                            <select class="form-select" id="pileType">
                                <option value="1">快充</option>
                                <option value="2">慢充</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">功率(kW)</label>
                            <input type="number" class="form-control" id="power" step="0.01">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">电压(V)</label>
                            <input type="number" class="form-control" id="voltage" step="0.01">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">电流(A)</label>
                            <input type="number" class="form-control" id="currentValue" step="0.01">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">单价(元/kWh)</label>
                            <input type="number" class="form-control" id="pricePerKwh" step="0.01">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">状态</label>
                            <select class="form-select" id="status">
                                <option value="0">离线</option>
                                <option value="1">空闲</option>
                                <option value="2">使用中</option>
                                <option value="3">故障</option>
                                <option value="4">维护中</option>
                            </select>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">安装日期</label>
                            <input type="date" class="form-control" id="installDate">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">桩图片</label>
                        <div class="d-flex align-items-start gap-2">
                            <div id="pileImagePreview" onclick="document.getElementById('pileImageFile').click()"
                                 style="width:120px;height:84px;border:1px dashed #ced4da;border-radius:6px;overflow:hidden;display:flex;align-items:center;justify-content:center;background:#f8f9fa;cursor:pointer;">
                                <span class="text-muted small">点击上传</span>
                            </div>
                            <div>
                                <input type="hidden" id="pileImage">
                                <input type="file" id="pileImageFile" accept="image/*" style="display:none;"
                                       onchange="pickImage(this,'pileImage','pileImagePreview')">
                                <button type="button" class="btn btn-outline-primary btn-sm"
                                        onclick="document.getElementById('pileImageFile').click()">选择图片</button>
                                <button type="button" class="btn btn-outline-secondary btn-sm mt-1"
                                        onclick="renderFormImage('pileImage','pileImagePreview','')">清除</button>
                            </div>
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
var stationList = [];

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

function loadStations() {
    $.ajax({
        url: ctx + '/pile/stations',
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) return;
            stationList = res.data || [];
            var html = '<option value="">全部站点</option>';
            var modalHtml = '<option value="">请选择站点</option>';
            for (var i = 0; i < stationList.length; i++) {
                html += '<option value="' + stationList[i].id + '">' + stationList[i].stationName + '</option>';
                modalHtml += '<option value="' + stationList[i].id + '">' + stationList[i].stationName + '</option>';
            }
            $('#searchStationId').html(html);
            $('#stationId').html(modalHtml);
        }
    });
}

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        pileCode: $('#searchPileCode').val(),
        stationId: $('#searchStationId').val(),
        pileType: $('#searchPileType').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/pile/data',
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
                    var typeBadge = r.pileType == 1 ? '<span class="badge bg-primary">快充</span>' : '<span class="badge bg-info">慢充</span>';
                    var statusBadge = '';
                    switch (r.status) {
                        case 0: statusBadge = '<span class="badge bg-success">空闲</span>'; break;
                        case 1: statusBadge = '<span class="badge bg-primary">使用中</span>'; break;
                        case 2: statusBadge = '<span class="badge bg-danger">故障</span>'; break;
                        case 3: statusBadge = '<span class="badge bg-warning">维护中</span>'; break;
                        default: statusBadge = '<span class="badge bg-secondary">未知</span>';
                    }
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + imgCell(r.pileImage, 72, 50) + '</td>' +
                        '<td>' + (r.pileCode || '') + '</td>' +
                        '<td>' + (r.pileName || '') + '</td>' +
                        '<td>' + (r.stationName || '') + '</td>' +
                        '<td>' + typeBadge + '</td>' +
                        '<td>' + (r.power != null ? r.power : '') + '</td>' +
                        '<td>' + (r.voltage != null ? r.voltage : '') + '</td>' +
                        '<td>' + (r.pricePerKwh != null ? r.pricePerKwh : '') + '</td>' +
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
    $('#modalTitle').text('新增充电桩');
    $('#dataForm')[0].reset();
    $('#dataId').val('');
    $('#pileType').val('1');
    $('#status').val('0');
    renderFormImage('pileImage', 'pileImagePreview', '');
    new bootstrap.Modal($('#dataModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/pile/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#modalTitle').text('编辑充电桩');
            $('#dataId').val(d.id);
            $('#pileCode').val(d.pileCode);
            $('#pileName').val(d.pileName);
            $('#stationId').val(d.stationId);
            $('#pileType').val(d.pileType);
            $('#power').val(d.power);
            $('#voltage').val(d.voltage);
            $('#currentValue').val(d.currentValue);
            $('#pricePerKwh').val(d.pricePerKwh);
            $('#status').val(d.status);
            $('#installDate').val(d.installDate ? d.installDate.substring(0, 10) : '');
            renderFormImage('pileImage', 'pileImagePreview', d.pileImage);
            new bootstrap.Modal($('#dataModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveData() {
    var pileCode = $('#pileCode').val().trim();
    var pileName = $('#pileName').val().trim();
    if (!pileCode) { alert('请输入桩编号'); return; }
    if (!pileName) { alert('请输入桩名称'); return; }

    var data = {
        pileCode: pileCode,
        pileName: pileName,
        stationId: $('#stationId').val() ? parseInt($('#stationId').val()) : null,
        pileType: parseInt($('#pileType').val()),
        power: $('#power').val() ? parseFloat($('#power').val()) : null,
        voltage: $('#voltage').val() ? parseFloat($('#voltage').val()) : null,
        currentValue: $('#currentValue').val() ? parseFloat($('#currentValue').val()) : null,
        pricePerKwh: $('#pricePerKwh').val() ? parseFloat($('#pricePerKwh').val()) : null,
        status: parseInt($('#status').val()),
        installDate: $('#installDate').val() || null,
        pileImage: $('#pileImage').val().trim()
    };

    var id = $('#dataId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/pile/update';
        method = 'PUT';
    } else {
        url = ctx + '/pile/add';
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
    if (!confirm('确定要删除该充电桩吗？')) return;
    $.ajax({
        url: ctx + '/pile/' + id,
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
        url: ctx + '/pile/batch',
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
    loadStations();
    loadData(1);
});
</script>
</body>
</html>
