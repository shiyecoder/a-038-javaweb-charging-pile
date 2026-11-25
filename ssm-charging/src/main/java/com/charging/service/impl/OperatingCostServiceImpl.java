package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.OperatingCost;
import com.charging.mapper.OperatingCostMapper;
import com.charging.service.OperatingCostService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class OperatingCostServiceImpl implements OperatingCostService {

    @Autowired
    private OperatingCostMapper operatingCostMapper;

    @Override
    public PageResult<OperatingCost> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<OperatingCost> result = operatingCostMapper.list(params);
        PageInfo<OperatingCost> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public OperatingCost getById(Long id) {
        return operatingCostMapper.getById(id);
    }

    @Override
    public int insert(OperatingCost cost) {
        return operatingCostMapper.insert(cost);
    }

    @Override
    public int update(OperatingCost cost) {
        return operatingCostMapper.update(cost);
    }

    @Override
    public int deleteById(Long id) {
        return operatingCostMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return operatingCostMapper.deleteByIds(ids);
    }
}
