package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.FaultReport;
import com.charging.mapper.FaultReportMapper;
import com.charging.service.FaultReportService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class FaultReportServiceImpl implements FaultReportService {

    @Autowired
    private FaultReportMapper faultReportMapper;

    @Override
    public PageResult<FaultReport> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<FaultReport> result = faultReportMapper.list(params);
        PageInfo<FaultReport> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public FaultReport getById(Long id) {
        return faultReportMapper.getById(id);
    }

    @Override
    public int insert(FaultReport faultReport) {
        return faultReportMapper.insert(faultReport);
    }

    @Override
    public int update(FaultReport faultReport) {
        return faultReportMapper.update(faultReport);
    }

    @Override
    public int deleteById(Long id) {
        return faultReportMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return faultReportMapper.deleteByIds(ids);
    }
}
