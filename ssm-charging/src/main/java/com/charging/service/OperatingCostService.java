package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.OperatingCost;

import java.util.List;
import java.util.Map;

public interface OperatingCostService {

    PageResult<OperatingCost> list(Map<String, Object> params, int pageNum, int pageSize);

    OperatingCost getById(Long id);

    int insert(OperatingCost cost);

    int update(OperatingCost cost);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
