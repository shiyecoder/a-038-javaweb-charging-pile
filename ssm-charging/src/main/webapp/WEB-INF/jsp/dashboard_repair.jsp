<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="运维工作台"/>
</jsp:include>
<jsp:include page="common/sidebar.jsp">
    <jsp:param name="pageTitle" value="运维工作台"/>
    <jsp:param name="currentMenu" value="dashboard"/>
</jsp:include>

<div class="dashboard-container">
    <!-- 统计卡片 -->
    <div class="row g-3 mb-3">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(255,77,79,0.1);color:#ff4d4f;"><i class="bi bi-exclamation-triangle"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="faultTotal">0</div>
                    <div class="stat-label">故障总数</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(250,173,20,0.1);color:#faad14;"><i class="bi bi-clock-history"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="faultPending">0</div>
                    <div class="stat-label">待处理故障</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon blue"><i class="bi bi-tools"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="repairTotal">0</div>
                    <div class="stat-label">维修工单总数</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon green"><i class="bi bi-calendar-check"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="maintenanceTotal">0</div>
                    <div class="stat-label">维护计划总数</div>
                </div>
            </div>
        </div>
    </div>

    <!-- 第二行: 状态概览 -->
    <div class="row g-3 mb-3">
        <div class="col-md-2">
            <div class="content-card text-center" style="padding:14px;">
                <div style="font-size:24px;font-weight:700;color:#ff4d4f;" id="faultProcessing">0</div>
                <div style="font-size:12px;color:#94a3b8;margin-top:2px;">处理中故障</div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="content-card text-center" style="padding:14px;">
                <div style="font-size:24px;font-weight:700;color:#52c41a;" id="faultResolved">0</div>
                <div style="font-size:12px;color:#94a3b8;margin-top:2px;">已解决故障</div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="content-card text-center" style="padding:14px;">
                <div style="font-size:24px;font-weight:700;color:#faad14;" id="repairPending">0</div>
                <div style="font-size:12px;color:#94a3b8;margin-top:2px;">待维修工单</div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="content-card text-center" style="padding:14px;">
                <div style="font-size:24px;font-weight:700;color:#1677ff;" id="repairProcessing">0</div>
                <div style="font-size:12px;color:#94a3b8;margin-top:2px;">维修中工单</div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="content-card text-center" style="padding:14px;">
                <div style="font-size:24px;font-weight:700;color:#52c41a;" id="repairCompleted">0</div>
                <div style="font-size:12px;color:#94a3b8;margin-top:2px;">已完成工单</div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="content-card text-center" style="padding:14px;">
                <div style="font-size:24px;font-weight:700;color:#ff4d4f;" id="faultPiles">0</div>
                <div style="font-size:12px;color:#94a3b8;margin-top:2px;">故障充电桩</div>
            </div>
        </div>
    </div>

    <!-- 第三行: 故障类型分布 + 最近故障 -->
    <div class="row g-3 mb-3">
        <div class="col-md-5">
            <div class="content-card" style="height:320px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">故障类型分布</div>
                <div id="faultTypeChart" style="height:270px;"></div>
            </div>
        </div>
        <div class="col-md-7">
            <div class="content-card" style="height:320px;overflow:auto;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">最近故障上报</div>
                <table class="table table-hover table-sm mb-0">
                    <thead><tr><th>编号</th><th>充电桩</th><th>站点</th><th>等级</th><th>状态</th><th>时间</th></tr></thead>
                    <tbody id="faultTableBody"></tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- 第四行: 最近维修工单 + 待执行维护计划 -->
    <div class="row g-3">
        <div class="col-md-7">
            <div class="content-card" style="height:300px;overflow:auto;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">最近维修工单</div>
                <table class="table table-hover table-sm mb-0">
                    <thead><tr><th>工单号</th><th>充电桩</th><th>站点</th><th>维修人</th><th>状态</th><th>时间</th></tr></thead>
                    <tbody id="repairTableBody"></tbody>
                </table>
            </div>
        </div>
        <div class="col-md-5">
            <div class="content-card" style="height:300px;overflow:auto;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">待执行维护计划</div>
                <table class="table table-hover table-sm mb-0">
                    <thead><tr><th>计划名称</th><th>站点</th><th>计划日期</th><th>负责人</th></tr></thead>
                    <tbody id="planTableBody"></tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
var tooltipStyle = {backgroundColor:'rgba(255,255,255,0.96)',borderColor:'#e8e8e8',textStyle:{color:'#333',fontSize:13},borderWidth:1};

var faultLevelMap = {1:'<span class="badge bg-info">低</span>',2:'<span class="badge bg-warning text-dark">中</span>',3:'<span class="badge bg-danger">高</span>'};
var faultStatusMap = {0:'<span class="badge bg-danger">待处理</span>',1:'<span class="badge bg-warning text-dark">处理中</span>',2:'<span class="badge bg-success">已解决</span>'};
var repairStatusMap = {0:'<span class="badge bg-secondary">待分配</span>',1:'<span class="badge bg-primary">维修中</span>',2:'<span class="badge bg-success">已完成</span>',3:'<span class="badge bg-danger">已关闭</span>'};

function loadData() {
    $.get(ctx + '/dashboard/repair', function(res) {
        if (res.code !== 200) return;
        var d = res.data;

        $('#faultTotal').text(d.faultTotal || 0);
        $('#faultPending').text(d.faultPending || 0);
        $('#faultProcessing').text(d.faultProcessing || 0);
        $('#faultResolved').text(d.faultResolved || 0);
        $('#repairTotal').text(d.repairTotal || 0);
        $('#repairPending').text(d.repairPending || 0);
        $('#repairProcessing').text(d.repairProcessing || 0);
        $('#repairCompleted').text(d.repairCompleted || 0);
        $('#maintenanceTotal').text(d.maintenanceTotal || 0);
        $('#faultPiles').text(d.faultPiles || 0);

        renderFaultTypeChart(d.faultTypeChart || {});
        renderFaultTable(d.recentFaults || []);
        renderRepairTable(d.recentRepairs || []);
        renderPlanTable(d.upcomingPlans || []);
    });
}

function renderFaultTypeChart(data) {
    var chart = echarts.init(document.getElementById('faultTypeChart'));
    var labels = data.labels || [];
    var values = data.values || [];
    var pieData = [];
    for (var i = 0; i < labels.length; i++) {
        pieData.push({name: labels[i], value: values[i] || 0});
    }
    chart.setOption({
        tooltip: $.extend({trigger:'item',formatter:'{b}: {c} ({d}%)'}, tooltipStyle),
        color: ['#ff4d4f','#faad14','#1677ff','#722ed1','#8c8c8c'],
        legend: {bottom:4,itemWidth:10,itemHeight:10,textStyle:{fontSize:11,color:'#666'}},
        series: [{type:'pie',radius:['35%','60%'],center:['50%','45%'],label:{fontSize:11},data:pieData}]
    });
    $(window).on('resize', function(){chart.resize();});
}

function renderFaultTable(list) {
    var html = '';
    for (var i = 0; i < list.length; i++) {
        var f = list[i];
        html += '<tr>'
            + '<td>' + (f.reportCode || '-') + '</td>'
            + '<td>' + (f.pileCode || '-') + '</td>'
            + '<td>' + (f.stationName || '-') + '</td>'
            + '<td>' + (faultLevelMap[f.faultLevel] || '-') + '</td>'
            + '<td>' + (faultStatusMap[f.status] || '-') + '</td>'
            + '<td>' + (f.createTime || '-') + '</td>'
            + '</tr>';
    }
    if (!list.length) html = '<tr><td colspan="6" class="text-center text-muted">暂无数据</td></tr>';
    $('#faultTableBody').html(html);
}

function renderRepairTable(list) {
    var html = '';
    for (var i = 0; i < list.length; i++) {
        var r = list[i];
        html += '<tr>'
            + '<td>' + (r.orderCode || '-') + '</td>'
            + '<td>' + (r.pileCode || '-') + '</td>'
            + '<td>' + (r.stationName || '-') + '</td>'
            + '<td>' + (r.repairUserName || '-') + '</td>'
            + '<td>' + (repairStatusMap[r.status] || '-') + '</td>'
            + '<td>' + (r.createTime || '-') + '</td>'
            + '</tr>';
    }
    if (!list.length) html = '<tr><td colspan="6" class="text-center text-muted">暂无数据</td></tr>';
    $('#repairTableBody').html(html);
}

function renderPlanTable(list) {
    var html = '';
    for (var i = 0; i < list.length; i++) {
        var p = list[i];
        html += '<tr>'
            + '<td>' + (p.planName || '-') + '</td>'
            + '<td>' + (p.stationName || '-') + '</td>'
            + '<td>' + (p.planDate || '-') + '</td>'
            + '<td>' + (p.responsibleUserName || '-') + '</td>'
            + '</tr>';
    }
    if (!list.length) html = '<tr><td colspan="4" class="text-center text-muted">暂无数据</td></tr>';
    $('#planTableBody').html(html);
}

$(function(){ loadData(); });
</script>
</body>
</html>
