package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.ChargingOrder;
import com.charging.mapper.ChargingOrderMapper;
import com.charging.service.ChargingOrderService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ChargingOrderServiceImpl implements ChargingOrderService {

    @Autowired
    private ChargingOrderMapper chargingOrderMapper;

    @Override
    public PageResult<ChargingOrder> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<ChargingOrder> result = chargingOrderMapper.list(params);
        PageInfo<ChargingOrder> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public ChargingOrder getById(Long id) {
        return chargingOrderMapper.getById(id);
    }

    @Override
    public int insert(ChargingOrder order) {
        return chargingOrderMapper.insert(order);
    }

    @Override
    public int update(ChargingOrder order) {
        return chargingOrderMapper.update(order);
    }

    @Override
    public int deleteById(Long id) {
        return chargingOrderMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return chargingOrderMapper.deleteByIds(ids);
    }
}
