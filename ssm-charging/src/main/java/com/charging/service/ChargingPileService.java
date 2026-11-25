package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.ChargingPile;

import java.util.List;
import java.util.Map;

public interface ChargingPileService {

    PageResult<ChargingPile> list(Map<String, Object> params, int pageNum, int pageSize);

    ChargingPile getById(Long id);

    int insert(ChargingPile pile);

    int update(ChargingPile pile);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
