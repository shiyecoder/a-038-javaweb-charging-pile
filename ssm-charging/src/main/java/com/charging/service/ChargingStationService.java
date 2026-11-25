package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.ChargingStation;

import java.util.List;
import java.util.Map;

public interface ChargingStationService {

    PageResult<ChargingStation> list(Map<String, Object> params, int pageNum, int pageSize);

    List<ChargingStation> listAll();

    ChargingStation getById(Long id);

    int insert(ChargingStation station);

    int update(ChargingStation station);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
