package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.ChargingRecord;

import java.util.List;
import java.util.Map;

public interface ChargingRecordService {

    PageResult<ChargingRecord> list(Map<String, Object> params, int pageNum, int pageSize);

    ChargingRecord getById(Long id);

    int insert(ChargingRecord record);

    int update(ChargingRecord record);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
