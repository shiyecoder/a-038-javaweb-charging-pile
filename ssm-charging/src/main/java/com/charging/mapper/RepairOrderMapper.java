package com.charging.mapper;

import com.charging.entity.RepairOrder;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface RepairOrderMapper {

    List<RepairOrder> list(Map<String, Object> params);

    RepairOrder getById(Long id);

    int insert(RepairOrder repairOrder);

    int update(RepairOrder repairOrder);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    int countTotal();

    int countByStatusValue(@Param("status") int status);

    List<Map<String, Object>> recentOrders(@Param("limit") int limit);
}
