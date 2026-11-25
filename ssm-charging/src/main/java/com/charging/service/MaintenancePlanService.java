package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.MaintenancePlan;

import java.util.List;
import java.util.Map;

public interface MaintenancePlanService {

    PageResult<MaintenancePlan> list(Map<String, Object> params, int pageNum, int pageSize);

    MaintenancePlan getById(Long id);

    int insert(MaintenancePlan plan);

    int update(MaintenancePlan plan);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
