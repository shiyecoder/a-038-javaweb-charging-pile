package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.ChargingOrder;

import java.util.List;
import java.util.Map;

public interface ChargingOrderService {

    PageResult<ChargingOrder> list(Map<String, Object> params, int pageNum, int pageSize);

    ChargingOrder getById(Long id);

    int insert(ChargingOrder order);

    int update(ChargingOrder order);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
