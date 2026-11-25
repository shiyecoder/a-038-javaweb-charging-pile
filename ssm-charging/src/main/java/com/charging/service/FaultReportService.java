package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.FaultReport;

import java.util.List;
import java.util.Map;

public interface FaultReportService {

    PageResult<FaultReport> list(Map<String, Object> params, int pageNum, int pageSize);

    FaultReport getById(Long id);

    int insert(FaultReport faultReport);

    int update(FaultReport faultReport);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
