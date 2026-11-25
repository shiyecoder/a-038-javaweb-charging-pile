<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="首页"/>
</jsp:include>
<jsp:include page="common/sidebar.jsp">
    <jsp:param name="pageTitle" value="首页"/>
    <jsp:param name="currentMenu" value="dashboard"/>
</jsp:include>

<!-- Dashboard Content -->
<div class="dashboard-container">
    <!-- Stat Cards Row -->
    <div class="row g-3 mb-3">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon blue"><i class="bi bi-ev-station"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="pileCount">0</div>
                    <div class="stat-label">充电桩总数</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon green"><i class="bi bi-receipt"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="todayOrders">0</div>
                    <div class="stat-label">今日订单</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon orange"><i class="bi bi-wallet2"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="monthRevenue">0.00</div>
                    <div class="stat-label">本月收入(元)</div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon red"><i class="bi bi-people"></i></div>
                <div class="stat-info">
                    <div class="stat-value" id="memberCount">0</div>
                    <div class="stat-label">会员总数</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Row 2: Charge Trend + Pile Status -->
    <div class="row g-3 mb-3">
        <div class="col-md-8">
            <div class="content-card" style="height:280px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">近7天充电量趋势</div>
                <div id="chargeTrendChart" style="height:230px;"></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="content-card" style="height:280px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">充电桩状态分布</div>
                <div id="pileStatusChart" style="height:230px;"></div>
            </div>
        </div>
    </div>

    <!-- Row 3: User Level + Station Rank + Pile Type -->
    <div class="row g-3 mb-3">
        <div class="col-md-4">
            <div class="content-card" style="height:260px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">用户等级分布</div>
                <div id="userLevelChart" style="height:210px;"></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="content-card" style="height:260px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">各站点收入排名</div>
                <div id="stationRankChart" style="height:210px;"></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="content-card" style="height:260px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">充电桩类型分布</div>
                <div id="pileTypeChart" style="height:210px;"></div>
            </div>
        </div>
    </div>

    <!-- Row 4: Revenue Trend + Order Status -->
    <div class="row g-3">
        <div class="col-md-6">
            <div class="content-card" style="height:260px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">近6个月收入趋势</div>
                <div id="revenueTrendChart" style="height:210px;"></div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="content-card" style="height:260px;">
                <div class="card-title" style="border:none;margin-bottom:8px;padding-bottom:0;">本月订单状态分布</div>
                <div id="orderStatusChart" style="height:210px;"></div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
var colorPalette = ['#1677ff', '#36cfc9', '#52c41a', '#13c2c2', '#2f54eb', '#1890ff', '#40a9ff'];
var tooltipStyle = {backgroundColor:'rgba(255,255,255,0.96)',borderColor:'#e8e8e8',textStyle:{color:'#333',fontSize:13},borderWidth:1};

function loadDashboard() {
    $.get(ctx + '/dashboard/statistics', function(res) {
        if (res.code !== 200) return;
        var d = res.data;
        $('#pileCount').text(d.pileCount || 0);
        $('#todayOrders').text(d.todayOrders || 0);
        $('#monthRevenue').text(d.monthRevenue || '0.00');
        $('#memberCount').text(d.memberCount || 0);

        renderChargeTrend(d.chargeTrend || {});
        renderPileStatus(d.pileStatus || {});
        renderUserLevel(d.userLevel || {});
        renderStationRank(d.stationRank || {});
        renderPileType(d.pileType || {});
        renderRevenueTrend(d.revenueTrend || {});
        renderOrderStatus(d.orderStatus || {});
    });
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

function renderUserLevel(data) {
    var chart = echarts.init(document.getElementById('userLevelChart'));
    chart.setOption({
        tooltip: $.extend({trigger:'item',formatter:'{b}: {c} ({d}%)'}, tooltipStyle),
        color: colorPalette,
        legend: {bottom:4,itemWidth:10,itemHeight:10,textStyle:{fontSize:11,color:'#666'}},
        series: [{type:'pie',radius:['35%','60%'],center:['50%','45%'],label:{fontSize:11},
            data:[{name:'普通用户',value:data.normal||0},{name:'白银会员',value:data.silver||0},{name:'黄金会员',value:data.gold||0},{name:'钻石会员',value:data.diamond||0}]}]
    });
    $(window).on('resize', function(){chart.resize();});
}

function renderStationRank(data) {
    var chart = echarts.init(document.getElementById('stationRankChart'));
    var names = (data.names||[]).slice(0,5).reverse();
    var values = (data.values||[]).slice(0,5).reverse();
    chart.setOption({
        tooltip: $.extend({trigger:'axis',axisPointer:{type:'shadow'}}, tooltipStyle),
        grid: {top:12,right:30,bottom:12,left:90},
        xAxis: {type:'value',splitLine:{lineStyle:{color:'#f0f0f0'}},axisLabel:{color:'#666',fontSize:11}},
        yAxis: {type:'category',data:names,axisLine:{show:false},axisTick:{show:false},axisLabel:{color:'#333',fontSize:11,width:80,overflow:'truncate'}},
        series: [{type:'bar',data:values,barWidth:16,itemStyle:{borderRadius:[0,4,4,0],
            color:new echarts.graphic.LinearGradient(0,0,1,0,[{offset:0,color:'#1677ff'},{offset:1,color:'#40a9ff'}])}}]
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

function renderRevenueTrend(data) {
    var chart = echarts.init(document.getElementById('revenueTrendChart'));
    chart.setOption({
        tooltip: $.extend({trigger:'axis'}, tooltipStyle),
        grid: {top:30,right:20,bottom:28,left:60},
        xAxis: {type:'category',data:data.months||[],axisLine:{lineStyle:{color:'#e0e0e0'}},axisLabel:{color:'#666',fontSize:11}},
        yAxis: {type:'value',name:'元',nameTextStyle:{color:'#999',fontSize:11},splitLine:{lineStyle:{color:'#f0f0f0'}},axisLabel:{color:'#666',fontSize:11}},
        series: [{type:'line',data:data.values||[],smooth:true,symbol:'circle',symbolSize:6,lineStyle:{color:'#13c2c2',width:2.5},itemStyle:{color:'#13c2c2'},
            areaStyle:{color:new echarts.graphic.LinearGradient(0,0,0,1,[{offset:0,color:'rgba(19,194,194,0.25)'},{offset:1,color:'rgba(19,194,194,0.02)'}])}}]
    });
    $(window).on('resize', function(){chart.resize();});
}

function renderOrderStatus(data) {
    var chart = echarts.init(document.getElementById('orderStatusChart'));
    chart.setOption({
        tooltip: $.extend({trigger:'item',formatter:'{b}: {c} ({d}%)'}, tooltipStyle),
        color: colorPalette,
        legend: {bottom:4,itemWidth:10,itemHeight:10,textStyle:{fontSize:11,color:'#666'}},
        series: [{type:'pie',radius:['40%','65%'],center:['50%','45%'],label:{fontSize:11},
            data:[{name:'待支付',value:data.pending||0},{name:'充电中',value:data.charging||0},{name:'已完成',value:data.completed||0},{name:'已取消',value:data.cancelled||0}]}]
    });
    $(window).on('resize', function(){chart.resize();});
}

$(function(){ loadDashboard(); });
</script>
</body>
</html>
