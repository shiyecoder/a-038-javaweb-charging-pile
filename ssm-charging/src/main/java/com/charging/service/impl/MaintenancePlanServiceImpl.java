package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.MaintenancePlan;
import com.charging.mapper.MaintenancePlanMapper;
import com.charging.service.MaintenancePlanService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class MaintenancePlanServiceImpl implements MaintenancePlanService {

    @Autowired
    private MaintenancePlanMapper maintenancePlanMapper;

    @Override
    public PageResult<MaintenancePlan> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<MaintenancePlan> result = maintenancePlanMapper.list(params);
        PageInfo<MaintenancePlan> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public MaintenancePlan getById(Long id) {
        return maintenancePlanMapper.getById(id);
    }

    @Override
    public int insert(MaintenancePlan plan) {
        return maintenancePlanMapper.insert(plan);
    }

    @Override
    public int update(MaintenancePlan plan) {
        return maintenancePlanMapper.update(plan);
    }

    @Override
    public int deleteById(Long id) {
        return maintenancePlanMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return maintenancePlanMapper.deleteByIds(ids);
    }
}
