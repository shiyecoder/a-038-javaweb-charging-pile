package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.RepairOrder;

import java.util.List;
import java.util.Map;

public interface RepairOrderService {

    PageResult<RepairOrder> list(Map<String, Object> params, int pageNum, int pageSize);

    RepairOrder getById(Long id);

    int insert(RepairOrder repairOrder);

    int update(RepairOrder repairOrder);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
