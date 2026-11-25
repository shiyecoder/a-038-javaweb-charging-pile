<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="充电站管理"/>
</jsp:include>
<jsp:include page="../common/sidebar.jsp">
    <jsp:param name="pageTitle" value="充电站管理"/>
    <jsp:param name="currentMenu" value="/station"/>
</jsp:include>

<div class="content-card">
    <!-- Toolbar -->
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <input type="text" class="form-control form-control-sm" style="width:160px;" id="searchStationName" placeholder="站点名称">
        <select class="form-select form-select-sm" style="width:120px;" id="searchStatus">
            <option value="">全部状态</option>
            <option value="1">运营中</option>
            <option value="0">停运</option>
            <option value="2">建设中</option>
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
                    <th style="width:90px;">站点图片</th>
                    <th>站点名称</th>
                    <th>地址</th>
                    <th>联系电话</th>
                    <th>营业时间</th>
                    <th style="width:80px;">总桩数</th>
                    <th style="width:80px;">可用桩数</th>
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

<!-- Station Modal -->
<div class="modal fade" id="dataModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">新增充电站</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="dataForm">
                    <input type="hidden" id="dataId">
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 站点名称</label>
                        <input type="text" class="form-control" id="stationName" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><span class="text-danger">*</span> 地址</label>
                        <input type="text" class="form-control" id="address" required>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">经度</label>
                            <input type="text" class="form-control" id="longitude">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">纬度</label>
                            <input type="text" class="form-control" id="latitude">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">联系电话</label>
                            <input type="text" class="form-control" id="contactPhone">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">营业时间</label>
                            <input type="text" class="form-control" id="businessHours" placeholder="如：08:00-22:00">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">总桩数</label>
                            <input type="number" class="form-control" id="totalPiles" min="0">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">可用桩数</label>
                            <input type="number" class="form-control" id="availablePiles" min="0">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">状态</label>
                        <select class="form-select" id="status">
                            <option value="1">运营中</option>
                            <option value="0">停运</option>
                            <option value="2">建设中</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">站点图片</label>
                        <div class="d-flex align-items-start gap-2">
                            <div id="stationImagePreview" onclick="document.getElementById('stationImageFile').click()"
                                 style="width:120px;height:84px;border:1px dashed #ced4da;border-radius:6px;overflow:hidden;display:flex;align-items:center;justify-content:center;background:#f8f9fa;cursor:pointer;">
                                <span class="text-muted small">点击上传</span>
                            </div>
                            <div>
                                <input type="hidden" id="stationImage">
                                <input type="file" id="stationImageFile" accept="image/*" style="display:none;"
                                       onchange="pickImage(this,'stationImage','stationImagePreview')">
                                <button type="button" class="btn btn-outline-primary btn-sm"
                                        onclick="document.getElementById('stationImageFile').click()">选择图片</button>
                                <button type="button" class="btn btn-outline-secondary btn-sm mt-1"
                                        onclick="renderFormImage('stationImage','stationImagePreview','')">清除</button>
                            </div>
                        </div>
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

function toggleCheckAll(el) {
    $('input[name="ids"]').prop('checked', el.checked);
}

function loadData(pageNum) {
    currentPage = pageNum || 1;
    var params = {
        pageNum: currentPage,
        pageSize: pageSize,
        stationName: $('#searchStationName').val(),
        status: $('#searchStatus').val()
    };
    $.ajax({
        url: ctx + '/station/data',
        type: 'GET',
        data: params,
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '加载失败'); return; }
            var data = res.data;
            var rows = data.list || data.records || [];
            var total = data.total || 0;
            var html = '';
            if (rows.length === 0) {
                html = '<tr><td colspan="12" class="text-center text-muted py-4">暂无数据</td></tr>';
            } else {
                for (var i = 0; i < rows.length; i++) {
                    var r = rows[i];
                    var statusBadge = '';
                    if (r.status == 1) statusBadge = '<span class="badge bg-success">运营中</span>';
                    else if (r.status == 0) statusBadge = '<span class="badge bg-danger">停运</span>';
                    else if (r.status == 2) statusBadge = '<span class="badge bg-warning">建设中</span>';
                    html += '<tr>' +
                        '<td><input type="checkbox" class="form-check-input" name="ids" value="' + r.id + '"></td>' +
                        '<td>' + r.id + '</td>' +
                        '<td>' + imgCell(r.stationImage, 72, 50) + '</td>' +
                        '<td>' + (r.stationName || '') + '</td>' +
                        '<td>' + (r.address || '') + '</td>' +
                        '<td>' + (r.contactPhone || '') + '</td>' +
                        '<td>' + (r.businessHours || '') + '</td>' +
                        '<td>' + (r.totalPiles != null ? r.totalPiles : '') + '</td>' +
                        '<td>' + (r.availablePiles != null ? r.availablePiles : '') + '</td>' +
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
    $('#modalTitle').text('新增充电站');
    $('#dataForm')[0].reset();
    $('#dataId').val('');
    $('#status').val('1');
    renderFormImage('stationImage', 'stationImagePreview', '');
    new bootstrap.Modal($('#dataModal')[0]).show();
}

function showEditModal(id) {
    $.ajax({
        url: ctx + '/station/' + id,
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取失败'); return; }
            var d = res.data;
            $('#modalTitle').text('编辑充电站');
            $('#dataId').val(d.id);
            $('#stationName').val(d.stationName);
            $('#address').val(d.address);
            $('#longitude').val(d.longitude);
            $('#latitude').val(d.latitude);
            $('#contactPhone').val(d.contactPhone);
            $('#businessHours').val(d.businessHours);
            $('#totalPiles').val(d.totalPiles);
            $('#availablePiles').val(d.availablePiles);
            $('#status').val(d.status);
            $('#description').val(d.description);
            renderFormImage('stationImage', 'stationImagePreview', d.stationImage);
            new bootstrap.Modal($('#dataModal')[0]).show();
        },
        error: function() { alert('请求失败'); }
    });
}

function saveData() {
    var stationName = $('#stationName').val().trim();
    var address = $('#address').val().trim();
    if (!stationName) { alert('请输入站点名称'); return; }
    if (!address) { alert('请输入地址'); return; }

    var data = {
        stationName: stationName,
        address: address,
        longitude: $('#longitude').val().trim(),
        latitude: $('#latitude').val().trim(),
        contactPhone: $('#contactPhone').val().trim(),
        businessHours: $('#businessHours').val().trim(),
        totalPiles: $('#totalPiles').val() ? parseInt($('#totalPiles').val()) : null,
        availablePiles: $('#availablePiles').val() ? parseInt($('#availablePiles').val()) : null,
        status: parseInt($('#status').val()),
        stationImage: $('#stationImage').val(),
        description: $('#description').val().trim()
    };

    var id = $('#dataId').val();
    var url, method;
    if (id) {
        data.id = parseInt(id);
        url = ctx + '/station/update';
        method = 'PUT';
    } else {
        url = ctx + '/station/add';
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
    if (!confirm('确定要删除该充电站吗？')) return;
    $.ajax({
        url: ctx + '/station/' + id,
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
        url: ctx + '/station/batch',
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
