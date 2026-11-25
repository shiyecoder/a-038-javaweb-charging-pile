package com.charging.mapper;

import com.charging.entity.MaintenancePlan;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface MaintenancePlanMapper {

    List<MaintenancePlan> list(Map<String, Object> params);

    MaintenancePlan getById(Long id);

    int insert(MaintenancePlan maintenancePlan);

    int update(MaintenancePlan maintenancePlan);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    int countTotal();

    int countByStatusValue(@Param("status") int status);

    List<Map<String, Object>> upcomingPlans(@Param("limit") int limit);
}
