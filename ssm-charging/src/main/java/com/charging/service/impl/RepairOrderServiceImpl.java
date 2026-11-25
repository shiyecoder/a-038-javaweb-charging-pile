package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.RepairOrder;
import com.charging.mapper.RepairOrderMapper;
import com.charging.service.RepairOrderService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class RepairOrderServiceImpl implements RepairOrderService {

    @Autowired
    private RepairOrderMapper repairOrderMapper;

    @Override
    public PageResult<RepairOrder> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<RepairOrder> result = repairOrderMapper.list(params);
        PageInfo<RepairOrder> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public RepairOrder getById(Long id) {
        return repairOrderMapper.getById(id);
    }

    @Override
    public int insert(RepairOrder repairOrder) {
        return repairOrderMapper.insert(repairOrder);
    }

    @Override
    public int update(RepairOrder repairOrder) {
        return repairOrderMapper.update(repairOrder);
    }

    @Override
    public int deleteById(Long id) {
        return repairOrderMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return repairOrderMapper.deleteByIds(ids);
    }
}
