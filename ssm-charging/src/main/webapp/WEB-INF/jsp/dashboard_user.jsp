<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="用户首页"/>
</jsp:include>
<jsp:include page="common/sidebar.jsp">
    <jsp:param name="pageTitle" value="用户首页"/>
    <jsp:param name="currentMenu" value="dashboard"/>
</jsp:include>

<div class="dashboard-container">
    <!-- 欢迎区域 -->
    <div class="content-card mb-3" style="background:linear-gradient(135deg,#1677ff 0%,#40a9ff 100%);color:#fff;padding:28px 32px;">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h4 style="margin:0 0 8px;font-weight:600;">欢迎回来，${sessionScope.loginUser.realName != null ? sessionScope.loginUser.realName : sessionScope.loginUser.username}！</h4>
                <p style="margin:0;opacity:0.85;font-size:14px;">电车充电桩管理系统为您提供便捷的充电服务查询</p>
            </div>
            <div class="col-md-4 text-end">
                <i class="bi bi-ev-front" style="font-size:64px;opacity:0.3;"></i>
            </div>
        </div>
    </div>

    <!-- 统计卡片 -->
    <div class="row g-3 mb-3">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon blue"><i class="bi bi-building"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="stationCount">0</div>
                    <div class="stat-label">充电站总数</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon green"><i class="bi bi-ev-station"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="pileIdle">0</div>
                    <div class="stat-label">空闲充电桩</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon orange"><i class="bi bi-lightning-charge"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="pileTotal">0</div>
                    <div class="stat-label">充电桩总数</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(82,196,26,0.1);color:#52c41a;"><i class="bi bi-check-circle"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="stationOnline">0</div>
                    <div class="stat-label">在线站点</div>
                </div>
            </div>
        </div>
    </div>

    <!-- 第二行: 充电桩状态 + 充电桩类型 -->
    <div class="row g-3 mb-3">
        <div class="col-md-6">
            <div class="content-card" style="height:280px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">充电桩实时状态</div>
                <div id="pileStatusChart" style="height:230px;"></div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="content-card" style="height:280px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">充电桩类型分布</div>
                <div id="pileTypeChart" style="height:230px;"></div>
            </div>
        </div>
    </div>

    <!-- 第三行: 充电量趋势 -->
    <div class="row g-3 mb-3">
        <div class="col-md-12">
            <div class="content-card" style="height:280px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">近7天充电量趋势</div>
                <div id="chargeTrendChart" style="height:230px;"></div>
            </div>
        </div>
    </div>

    <!-- 第四行: 充电站列表 + 最近订单 -->
    <div class="row g-3">
        <div class="col-md-6">
            <div class="content-card" style="height:320px;overflow:auto;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">热门充电站</div>
                <table class="table table-hover table-sm mb-0">
                    <thead><tr><th>站点名称</th><th>累计收入(元)</th></tr></thead>
                    <tbody id="stationTableBody"></tbody>
                </table>
            </div>
        </div>
        <div class="col-md-6">
            <div class="content-card" style="height:320px;overflow:auto;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">最近充电订单</div>
                <table class="table table-hover table-sm mb-0">
                    <thead><tr><th>订单号</th><th>会员</th><th>金额</th><th>状态</th><th>时间</th></tr></thead>
                    <tbody id="orderTableBody"></tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
var colorPalette = ['#1677ff','#36cfc9','#52c41a','#13c2c2','#2f54eb','#1890ff','#40a9ff'];
var tooltipStyle = {backgroundColor:'rgba(255,255,255,0.96)',borderColor:'#e8e8e8',textStyle:{color:'#333',fontSize:13},borderWidth:1};

var orderStatusMap = {0:'<span class="badge bg-warning text-dark">待支付</span>',1:'<span class="badge bg-primary">充电中</span>',2:'<span class="badge bg-success">已完成</span>',3:'<span class="badge bg-secondary">已取消</span>'};

function loadData() {
    $.get(ctx + '/dashboard/user', function(res) {
        if (res.code !== 200) return;
        var d = res.data;

        $('#stationCount').text(d.stationCount || 0);
        $('#stationOnline').text(d.stationOnline || 0);
        $('#pileTotal').text(d.pileTotal || 0);
        $('#pileIdle').text(d.pileIdle || 0);

        renderPileStatus(d.pileStatus || {});
        renderPileType(d.pileType || {});
        renderChargeTrend(d.chargeTrend || {});
        renderStationTable(d.stationList || []);
        renderOrderTable(d.recentOrders || []);
    });
}

function renderPileStatus(data) {
    var chart = echarts.init(document.getElementById('pileStatusChart'));
    chart.setOption({
        tooltip: $.extend({trigger:'item',formatter:'{b}: {c} ({d}%)'}, tooltipStyle),
        color: ['#52c41a','#1677ff','#ff4d4f','#faad14'],
        legend: {bottom:4,itemWidth:10,itemHeight:10,textStyle:{fontSize:11,color:'#666'}},
        series: [{type:'pie',radius:['35%','60%'],center:['50%','45%'],label:{fontSize:11},
            data:[{name:'空闲',value:data.idle||0},{name:'使用中',value:data.inUse||0},{name:'故障',value:data.fault||0},{name:'维护中',value:data.maintenance||0}]}]
    });
    $(window).on('resize', function(){chart.resize();});
}

function renderPileType(data) {
    var chart = echarts.init(document.getElementById('pileTypeChart'));
    chart.setOption({
        tooltip: $.extend({trigger:'item',formatter:'{b}: {c} ({d}%)'}, tooltipStyle),
        color: ['#1677ff','#36cfc9'],
        legend: {bottom:4,itemWidth:10,itemHeight:10,textStyle:{fontSize:11,color:'#666'}},
        series: [{type:'pie',radius:['35%','60%'],center:['50%','45%'],label:{fontSize:11},
            data:[{name:'快充',value:data.fast||0},{name:'慢充',value:data.slow||0}]}]
    });
    $(window).on('resize', function(){chart.resize();});
}

function renderChargeTrend(data) {
    var chart = echarts.init(document.getElementById('chargeTrendChart'));
    chart.setOption({
        tooltip: $.extend({trigger:'axis'}, tooltipStyle),
        grid: {top:30,right:20,bottom:28,left:50},
        xAxis: {type:'category',data:data.dates||[],axisLine:{lineStyle:{color:'#e0e0e0'}},axisLabel:{color:'#666',fontSize:11}},
        yAxis: {type:'value',name:'kWh',nameTextStyle:{color:'#999',fontSize:11},splitLine:{lineStyle:{color:'#f0f0f0'}},axisLabel:{color:'#666',fontSize:11}},
        series: [{type:'line',data:data.values||[],smooth:true,symbol:'circle',symbolSize:6,lineStyle:{color:'#1677ff',width:2.5},itemStyle:{color:'#1677ff'},
            areaStyle:{color:new echarts.graphic.LinearGradient(0,0,0,1,[{offset:0,color:'rgba(22,119,255,0.25)'},{offset:1,color:'rgba(22,119,255,0.02)'}])}}]
    });
    $(window).on('resize', function(){chart.resize();});
}

function renderStationTable(list) {
    var html = '';
    for (var i = 0; i < list.length; i++) {
        var s = list[i];
        var rank = i + 1;
        var rankBadge = rank <= 3
            ? '<span class="badge" style="background:' + ['#ff4d4f','#faad14','#1677ff'][rank-1] + ';min-width:22px;">' + rank + '</span> '
            : '<span class="text-muted" style="display:inline-block;min-width:22px;text-align:center;">' + rank + '</span> ';
        html += '<tr>'
            + '<td>' + rankBadge + (s.name || '-') + '</td>'
            + '<td>' + (s.revenue != null ? parseFloat(s.revenue).toFixed(2) : '0.00') + '</td>'
            + '</tr>';
    }
    if (!list.length) html = '<tr><td colspan="2" class="text-center text-muted">暂无数据</td></tr>';
    $('#stationTableBody').html(html);
}

function renderOrderTable(list) {
    var html = '';
    for (var i = 0; i < list.length; i++) {
        var o = list[i];
        html += '<tr>'
            + '<td style="font-size:12px;">' + (o.orderCode || '-') + '</td>'
            + '<td>' + (o.memberName || '-') + '</td>'
            + '<td>' + (o.payAmount != null ? parseFloat(o.payAmount).toFixed(2) : '-') + '</td>'
            + '<td>' + (orderStatusMap[o.orderStatus] || '-') + '</td>'
            + '<td>' + (o.createTime || '-') + '</td>'
            + '</tr>';
    }
    if (!list.length) html = '<tr><td colspan="5" class="text-center text-muted">暂无数据</td></tr>';
    $('#orderTableBody').html(html);
}

$(function(){ loadData(); });
</script>
</body>
</html>
