package com.charging.service.impl;

import com.charging.mapper.*;
import com.charging.service.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.*;

@Service
public class DashboardServiceImpl implements DashboardService {

    @Autowired
    private ChargingPileMapper chargingPileMapper;

    @Autowired
    private ChargingOrderMapper chargingOrderMapper;

    @Autowired
    private ChargingRecordMapper chargingRecordMapper;

    @Autowired
    private MemberMapper memberMapper;

    @Autowired
    private ChargingStationMapper chargingStationMapper;

    @Autowired
    private FaultReportMapper faultReportMapper;

    @Autowired
    private RepairOrderMapper repairOrderMapper;

    @Autowired
    private MaintenancePlanMapper maintenancePlanMapper;

    @Override
    public Map<String, Object> getAllStatistics() {
        Map<String, Object> result = new HashMap<>();

        List<Map<String, Object>> pileStatusRaw = chargingPileMapper.countByStatus();
        int pileCount = 0;
        for (Map<String, Object> m : pileStatusRaw) {
            pileCount += toInt(m.get("count"));
        }
        result.put("pileCount", pileCount);

        result.put("todayOrders", chargingOrderMapper.countToday());

        // 只取当月那一行：窗口是“最近 1 个月”，直接取第 0 行拿到的是上月收入
        List<Map<String, Object>> monthlyRevenueRaw = chargingOrderMapper.getMonthlyRevenue(1);
        BigDecimal monthRevenue = BigDecimal.ZERO;
        String currentMonthKey = new SimpleDateFormat("yyyy-MM").format(new Date());
        if (monthlyRevenueRaw != null) {
            for (Map<String, Object> m : monthlyRevenueRaw) {
                if (currentMonthKey.equals(String.valueOf(m.get("month"))) && m.get("revenue") != null) {
                    monthRevenue = new BigDecimal(m.get("revenue").toString());
                }
            }
        }
        result.put("monthRevenue", monthRevenue.toString());

        List<Map<String, Object>> memberLevelRaw = memberMapper.countByLevel();
        int memberCount = 0;
        for (Map<String, Object> m : memberLevelRaw) {
            memberCount += toInt(m.get("count"));
        }
        result.put("memberCount", memberCount);

        Map<String, Object> pileStatus = new HashMap<>();
        pileStatus.put("idle", 0);
        pileStatus.put("inUse", 0);
        pileStatus.put("fault", 0);
        pileStatus.put("maintenance", 0);
        for (Map<String, Object> m : pileStatusRaw) {
            int status = toInt(m.get("status"));
            int count = toInt(m.get("count"));
            switch (status) {
                case 0: pileStatus.put("idle", count); break;
                case 1: pileStatus.put("inUse", count); break;
                case 2: pileStatus.put("fault", count); break;
                case 3: pileStatus.put("maintenance", count); break;
            }
        }
        result.put("pileStatus", pileStatus);

        List<Map<String, Object>> pileTypeRaw = chargingPileMapper.countByType();
        Map<String, Object> pileType = new HashMap<>();
        pileType.put("fast", 0);
        pileType.put("slow", 0);
        for (Map<String, Object> m : pileTypeRaw) {
            int type = toInt(m.get("pileType"));
            int count = toInt(m.get("count"));
            if (type == 1) pileType.put("fast", count);
            else if (type == 2) pileType.put("slow", count);
        }
        result.put("pileType", pileType);

        List<Map<String, Object>> monthOrderStatusRaw = chargingOrderMapper.countCurrentMonthByStatus();
        Map<String, Object> orderStatus = new HashMap<>();
        orderStatus.put("pending", 0);
        orderStatus.put("charging", 0);
        orderStatus.put("completed", 0);
        orderStatus.put("cancelled", 0);
        for (Map<String, Object> m : monthOrderStatusRaw) {
            int status = toInt(m.get("orderStatus"));
            int count = toInt(m.get("count"));
            switch (status) {
                case 0: orderStatus.put("pending", count); break;
                case 1: orderStatus.put("charging", count); break;
                case 2: orderStatus.put("completed", count); break;
                case 3: orderStatus.put("cancelled", count); break;
            }
        }
        result.put("orderStatus", orderStatus);

        Map<String, Object> userLevel = new HashMap<>();
        userLevel.put("normal", 0);
        userLevel.put("silver", 0);
        userLevel.put("gold", 0);
        userLevel.put("diamond", 0);
        for (Map<String, Object> m : memberLevelRaw) {
            int level = toInt(m.get("memberLevel"));
            int count = toInt(m.get("count"));
            switch (level) {
                case 1: userLevel.put("normal", count); break;
                case 2: userLevel.put("silver", count); break;
                case 3: userLevel.put("gold", count); break;
                case 4: userLevel.put("diamond", count); break;
            }
        }
        result.put("userLevel", userLevel);

        List<Map<String, Object>> chargeTrendRaw = chargingRecordMapper.getRecentDaysChargeQuantity(7);
        Map<String, Object> chargeTrend = new HashMap<>();
        List<String> trendDates = new ArrayList<>();
        List<Object> trendValues = new ArrayList<>();
        // SQL 只返回有记录的日子，缺的日子要补 0，否则折线会断点、全空时图表一片空白
        Map<String, Object> quantityByDay = new HashMap<>();
        if (chargeTrendRaw != null) {
            for (Map<String, Object> m : chargeTrendRaw) {
                Object d = m.get("date");
                if (d == null) {
                    continue;
                }
                String key = String.valueOf(d);
                if (key.length() > 10) {
                    key = key.substring(0, 10);
                }
                quantityByDay.put(key, m.get("quantity") != null ? m.get("quantity") : 0);
            }
        }
        SimpleDateFormat dayFormat = new SimpleDateFormat("yyyy-MM-dd");
        Calendar dayCursor = Calendar.getInstance();
        dayCursor.add(Calendar.DAY_OF_MONTH, -6);
        for (int i = 0; i < 7; i++) {
            String key = dayFormat.format(dayCursor.getTime());
            trendDates.add(key);
            Object value = quantityByDay.get(key);
            trendValues.add(value != null ? value : 0);
            dayCursor.add(Calendar.DAY_OF_MONTH, 1);
        }
        chargeTrend.put("dates", trendDates);
        chargeTrend.put("values", trendValues);
        result.put("chargeTrend", chargeTrend);

        List<Map<String, Object>> stationRankRaw = chargingStationMapper.getStationRevenueRank(10);
        Map<String, Object> stationRank = new HashMap<>();
        List<String> rankNames = new ArrayList<>();
        List<Object> rankValues = new ArrayList<>();
        if (stationRankRaw != null) {
            for (Map<String, Object> m : stationRankRaw) {
                rankNames.add(String.valueOf(m.get("stationName")));
                rankValues.add(m.get("totalRevenue") != null ? m.get("totalRevenue") : 0);
            }
        }
        stationRank.put("names", rankNames);
        stationRank.put("values", rankValues);
        result.put("stationRank", stationRank);

        List<Map<String, Object>> revenueTrendRaw = chargingOrderMapper.getMonthlyRevenue(6);
        Map<String, Object> revenueTrend = new HashMap<>();
        List<String> revenueMonths = new ArrayList<>();
        List<Object> revenueValues = new ArrayList<>();
        if (revenueTrendRaw != null) {
            for (Map<String, Object> m : revenueTrendRaw) {
                revenueMonths.add(String.valueOf(m.get("month")));
                revenueValues.add(m.get("revenue") != null ? m.get("revenue") : 0);
            }
        }
        revenueTrend.put("months", revenueMonths);
        revenueTrend.put("values", revenueValues);
        result.put("revenueTrend", revenueTrend);

        return result;
    }

    @Override
    public Map<String, Object> getOperatorStatistics() {
        Map<String, Object> result = new HashMap<>();

        result.put("stationCount", chargingStationMapper.countTotal());
        result.put("stationOnline", chargingStationMapper.countByStatusValue(1));

        List<Map<String, Object>> pileStatusRaw = chargingPileMapper.countByStatus();
        int pileCount = 0;
        Map<String, Object> pileStatus = new HashMap<>();
        pileStatus.put("idle", 0);
        pileStatus.put("inUse", 0);
        pileStatus.put("fault", 0);
        pileStatus.put("maintenance", 0);
        for (Map<String, Object> m : pileStatusRaw) {
            int status = toInt(m.get("status"));
            int count = toInt(m.get("count"));
            pileCount += count;
            switch (status) {
                case 0: pileStatus.put("idle", count); break;
                case 1: pileStatus.put("inUse", count); break;
                case 2: pileStatus.put("fault", count); break;
                case 3: pileStatus.put("maintenance", count); break;
            }
        }
        result.put("pileCount", pileCount);
        result.put("pileStatus", pileStatus);

        result.put("todayOrders", chargingOrderMapper.countToday());
        result.put("totalOrders", chargingOrderMapper.countTotalOrders());

        // 只取当月那一行，避免把上月收入当成“本月收入”
        List<Map<String, Object>> monthlyRevenueRaw = chargingOrderMapper.getMonthlyRevenue(1);
        BigDecimal monthRevenue = BigDecimal.ZERO;
        String currentMonthKey = new SimpleDateFormat("yyyy-MM").format(new Date());
        if (monthlyRevenueRaw != null) {
            for (Map<String, Object> m : monthlyRevenueRaw) {
                if (currentMonthKey.equals(String.valueOf(m.get("month"))) && m.get("revenue") != null) {
                    monthRevenue = new BigDecimal(m.get("revenue").toString());
                }
            }
        }
        result.put("monthRevenue", monthRevenue.toString());

        List<Map<String, Object>> memberLevelRaw = memberMapper.countByLevel();
        int memberCount = 0;
        for (Map<String, Object> m : memberLevelRaw) {
            memberCount += toInt(m.get("count"));
        }
        result.put("memberCount", memberCount);

        List<Map<String, Object>> chargeTrendRaw = chargingRecordMapper.getRecentDaysChargeQuantity(7);
        Map<String, Object> chargeTrend = new HashMap<>();
        List<String> trendDates = new ArrayList<>();
        List<Object> trendValues = new ArrayList<>();
        // SQL 只返回有记录的日子，缺的日子要补 0，否则折线会断点、全空时图表一片空白
        Map<String, Object> quantityByDay = new HashMap<>();
        if (chargeTrendRaw != null) {
            for (Map<String, Object> m : chargeTrendRaw) {
                Object d = m.get("date");
                if (d == null) {
                    continue;
                }
                String key = String.valueOf(d);
                if (key.length() > 10) {
                    key = key.substring(0, 10);
                }
                quantityByDay.put(key, m.get("quantity") != null ? m.get("quantity") : 0);
            }
        }
        SimpleDateFormat dayFormat = new SimpleDateFormat("yyyy-MM-dd");
        Calendar dayCursor = Calendar.getInstance();
        dayCursor.add(Calendar.DAY_OF_MONTH, -6);
        for (int i = 0; i < 7; i++) {
            String key = dayFormat.format(dayCursor.getTime());
            trendDates.add(key);
            Object value = quantityByDay.get(key);
            trendValues.add(value != null ? value : 0);
            dayCursor.add(Calendar.DAY_OF_MONTH, 1);
        }
        chargeTrend.put("dates", trendDates);
        chargeTrend.put("values", trendValues);
        result.put("chargeTrend", chargeTrend);

        List<Map<String, Object>> revenueTrendRaw = chargingOrderMapper.getMonthlyRevenue(6);
        Map<String, Object> revenueTrend = new HashMap<>();
        List<String> revenueMonths = new ArrayList<>();
        List<Object> revenueValues = new ArrayList<>();
        if (revenueTrendRaw != null) {
            for (Map<String, Object> m : revenueTrendRaw) {
                revenueMonths.add(String.valueOf(m.get("month")));
                revenueValues.add(m.get("revenue") != null ? m.get("revenue") : 0);
            }
        }
        revenueTrend.put("months", revenueMonths);
        revenueTrend.put("values", revenueValues);
        result.put("revenueTrend", revenueTrend);

        List<Map<String, Object>> monthOrderStatusRaw = chargingOrderMapper.countCurrentMonthByStatus();
        Map<String, Object> orderStatus = new HashMap<>();
        orderStatus.put("pending", 0);
        orderStatus.put("charging", 0);
        orderStatus.put("completed", 0);
        orderStatus.put("cancelled", 0);
        for (Map<String, Object> m : monthOrderStatusRaw) {
            int s = toInt(m.get("orderStatus"));
            int c = toInt(m.get("count"));
            switch (s) {
                case 0: orderStatus.put("pending", c); break;
                case 1: orderStatus.put("charging", c); break;
                case 2: orderStatus.put("completed", c); break;
                case 3: orderStatus.put("cancelled", c); break;
            }
        }
        result.put("orderStatus", orderStatus);

        List<Map<String, Object>> stationRankRaw = chargingStationMapper.getStationRevenueRank(5);
        Map<String, Object> stationRank = new HashMap<>();
        List<String> rankNames = new ArrayList<>();
        List<Object> rankValues = new ArrayList<>();
        if (stationRankRaw != null) {
            for (Map<String, Object> m : stationRankRaw) {
                rankNames.add(String.valueOf(m.get("stationName")));
                rankValues.add(m.get("totalRevenue") != null ? m.get("totalRevenue") : 0);
            }
        }
        stationRank.put("names", rankNames);
        stationRank.put("values", rankValues);
        result.put("stationRank", stationRank);

        return result;
    }

    @Override
    public Map<String, Object> getRepairStatistics() {
        Map<String, Object> result = new HashMap<>();

        result.put("faultTotal", faultReportMapper.countTotal());
        result.put("faultPending", faultReportMapper.countByStatusValue(0));
        result.put("faultProcessing", faultReportMapper.countByStatusValue(1));
        result.put("faultResolved", faultReportMapper.countByStatusValue(2));

        result.put("repairTotal", repairOrderMapper.countTotal());
        result.put("repairPending", repairOrderMapper.countByStatusValue(0));
        result.put("repairProcessing", repairOrderMapper.countByStatusValue(1));
        result.put("repairCompleted", repairOrderMapper.countByStatusValue(2));

        result.put("maintenanceTotal", maintenancePlanMapper.countTotal());
        result.put("maintenancePending", maintenancePlanMapper.countByStatusValue(0));

        List<Map<String, Object>> faultTypeRaw = faultReportMapper.countGroupByFaultType();
        Map<String, Object> faultTypeChart = new HashMap<>();
        List<String> ftLabels = new ArrayList<>();
        List<Object> ftValues = new ArrayList<>();
        String[] faultTypeNames = {"电气故障", "机械故障", "通信故障", "软件故障", "其他"};
        if (faultTypeRaw != null) {
            for (Map<String, Object> m : faultTypeRaw) {
                int ft = toInt(m.get("faultType"));
                String label = (ft >= 1 && ft <= faultTypeNames.length) ? faultTypeNames[ft - 1] : "未知";
                ftLabels.add(label);
                ftValues.add(m.get("count"));
            }
        }
        faultTypeChart.put("labels", ftLabels);
        faultTypeChart.put("values", ftValues);
        result.put("faultTypeChart", faultTypeChart);

        SimpleDateFormat sdf = new SimpleDateFormat("MM-dd HH:mm");
        List<Map<String, Object>> recentFaults = faultReportMapper.recentFaults(8);
        List<Map<String, Object>> faultList = new ArrayList<>();
        if (recentFaults != null) {
            for (Map<String, Object> m : recentFaults) {
                Map<String, Object> item = new HashMap<>();
                item.put("reportCode", m.get("reportCode"));
                item.put("pileCode", m.get("pileCode"));
                item.put("stationName", m.get("stationName"));
                item.put("faultLevel", toInt(m.get("faultLevel")));
                item.put("status", toInt(m.get("status")));
                if (m.get("createTime") != null) {
                    item.put("createTime", sdf.format(m.get("createTime")));
                }
                faultList.add(item);
            }
        }
        result.put("recentFaults", faultList);

        List<Map<String, Object>> recentRepairs = repairOrderMapper.recentOrders(8);
        List<Map<String, Object>> repairList = new ArrayList<>();
        if (recentRepairs != null) {
            for (Map<String, Object> m : recentRepairs) {
                Map<String, Object> item = new HashMap<>();
                item.put("orderCode", m.get("orderCode"));
                item.put("pileCode", m.get("pileCode"));
                item.put("stationName", m.get("stationName"));
                item.put("repairUserName", m.get("repairUserName"));
                item.put("status", toInt(m.get("status")));
                if (m.get("createTime") != null) {
                    item.put("createTime", sdf.format(m.get("createTime")));
                }
                repairList.add(item);
            }
        }
        result.put("recentRepairs", repairList);

        List<Map<String, Object>> upcoming = maintenancePlanMapper.upcomingPlans(5);
        List<Map<String, Object>> planList = new ArrayList<>();
        SimpleDateFormat sdf2 = new SimpleDateFormat("yyyy-MM-dd");
        if (upcoming != null) {
            for (Map<String, Object> m : upcoming) {
                Map<String, Object> item = new HashMap<>();
                item.put("planName", m.get("planName"));
                item.put("pileCode", m.get("pileCode"));
                item.put("stationName", m.get("stationName"));
                item.put("responsibleUserName", m.get("responsibleUserName"));
                item.put("status", toInt(m.get("status")));
                if (m.get("planDate") != null) {
                    item.put("planDate", sdf2.format(m.get("planDate")));
                }
                planList.add(item);
            }
        }
        result.put("upcomingPlans", planList);

        List<Map<String, Object>> pileStatusRaw = chargingPileMapper.countByStatus();
        int faultPiles = 0;
        int totalPiles = 0;
        for (Map<String, Object> m : pileStatusRaw) {
            int s = toInt(m.get("status"));
            int c = toInt(m.get("count"));
            totalPiles += c;
            if (s == 2) faultPiles = c;
        }
        result.put("totalPiles", totalPiles);
        result.put("faultPiles", faultPiles);

        return result;
    }

    @Override
    public Map<String, Object> getUserStatistics() {
        Map<String, Object> result = new HashMap<>();

        result.put("stationCount", chargingStationMapper.countTotal());
        result.put("stationOnline", chargingStationMapper.countByStatusValue(1));

        List<Map<String, Object>> pileStatusRaw = chargingPileMapper.countByStatus();
        int pileTotal = 0;
        int pileIdle = 0;
        for (Map<String, Object> m : pileStatusRaw) {
            int s = toInt(m.get("status"));
            int c = toInt(m.get("count"));
            pileTotal += c;
            if (s == 0) pileIdle = c;
        }
        result.put("pileTotal", pileTotal);
        result.put("pileIdle", pileIdle);

        List<Map<String, Object>> pileTypeRaw = chargingPileMapper.countByType();
        Map<String, Object> pileType = new HashMap<>();
        pileType.put("fast", 0);
        pileType.put("slow", 0);
        for (Map<String, Object> m : pileTypeRaw) {
            int type = toInt(m.get("pileType"));
            int count = toInt(m.get("count"));
            if (type == 1) pileType.put("fast", count);
            else if (type == 2) pileType.put("slow", count);
        }
        result.put("pileType", pileType);

        Map<String, Object> pileStatus = new HashMap<>();
        pileStatus.put("idle", 0);
        pileStatus.put("inUse", 0);
        pileStatus.put("fault", 0);
        pileStatus.put("maintenance", 0);
        for (Map<String, Object> m : pileStatusRaw) {
            int s = toInt(m.get("status"));
            int c = toInt(m.get("count"));
            switch (s) {
                case 0: pileStatus.put("idle", c); break;
                case 1: pileStatus.put("inUse", c); break;
                case 2: pileStatus.put("fault", c); break;
                case 3: pileStatus.put("maintenance", c); break;
            }
        }
        result.put("pileStatus", pileStatus);

        List<Map<String, Object>> stationRankRaw = chargingStationMapper.getStationRevenueRank(10);
        List<Map<String, Object>> stationList = new ArrayList<>();
        if (stationRankRaw != null) {
            for (Map<String, Object> m : stationRankRaw) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", m.get("stationName"));
                item.put("revenue", m.get("totalRevenue"));
                stationList.add(item);
            }
        }
        result.put("stationList", stationList);

        List<Map<String, Object>> recentOrdersRaw = chargingOrderMapper.recentOrders(8);
        SimpleDateFormat sdf = new SimpleDateFormat("MM-dd HH:mm");
        List<Map<String, Object>> orderList = new ArrayList<>();
        if (recentOrdersRaw != null) {
            for (Map<String, Object> m : recentOrdersRaw) {
                Map<String, Object> item = new HashMap<>();
                item.put("orderCode", m.get("orderCode"));
                item.put("memberName", m.get("memberName"));
                item.put("payAmount", m.get("payAmount"));
                item.put("orderStatus", toInt(m.get("orderStatus")));
                if (m.get("createTime") != null) {
                    item.put("createTime", sdf.format(m.get("createTime")));
                }
                orderList.add(item);
            }
        }
        result.put("recentOrders", orderList);

        List<Map<String, Object>> chargeTrendRaw = chargingRecordMapper.getRecentDaysChargeQuantity(7);
        Map<String, Object> chargeTrend = new HashMap<>();
        List<String> trendDates = new ArrayList<>();
        List<Object> trendValues = new ArrayList<>();
        // SQL 只返回有记录的日子，缺的日子要补 0，否则折线会断点、全空时图表一片空白
        Map<String, Object> quantityByDay = new HashMap<>();
        if (chargeTrendRaw != null) {
            for (Map<String, Object> m : chargeTrendRaw) {
                Object d = m.get("date");
                if (d == null) {
                    continue;
                }
                String key = String.valueOf(d);
                if (key.length() > 10) {
                    key = key.substring(0, 10);
                }
                quantityByDay.put(key, m.get("quantity") != null ? m.get("quantity") : 0);
            }
        }
        SimpleDateFormat dayFormat = new SimpleDateFormat("yyyy-MM-dd");
        Calendar dayCursor = Calendar.getInstance();
        dayCursor.add(Calendar.DAY_OF_MONTH, -6);
        for (int i = 0; i < 7; i++) {
            String key = dayFormat.format(dayCursor.getTime());
            trendDates.add(key);
            Object value = quantityByDay.get(key);
            trendValues.add(value != null ? value : 0);
            dayCursor.add(Calendar.DAY_OF_MONTH, 1);
        }
        chargeTrend.put("dates", trendDates);
        chargeTrend.put("values", trendValues);
        result.put("chargeTrend", chargeTrend);

        return result;
    }

    private int toInt(Object obj) {
        if (obj == null) return 0;
        if (obj instanceof Number) return ((Number) obj).intValue();
        try { return Integer.parseInt(obj.toString()); } catch (Exception e) { return 0; }
    }
}
