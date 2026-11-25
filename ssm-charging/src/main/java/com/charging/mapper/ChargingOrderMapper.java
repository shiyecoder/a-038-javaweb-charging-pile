package com.charging.mapper;

import com.charging.entity.ChargingOrder;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface ChargingOrderMapper {

    List<ChargingOrder> list(Map<String, Object> params);

    ChargingOrder getById(Long id);

    int insert(ChargingOrder chargingOrder);

    int update(ChargingOrder chargingOrder);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    List<Map<String, Object>> getMonthlyRevenue(@Param("months") int months);

    List<Map<String, Object>> countByStatus();

    int countToday();

    List<Map<String, Object>> countCurrentMonthByStatus();

    int countTotalOrders();

    List<Map<String, Object>> recentOrders(@Param("limit") int limit);
}
