package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.ChargingPile;
import com.charging.mapper.ChargingPileMapper;
import com.charging.service.ChargingPileService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ChargingPileServiceImpl implements ChargingPileService {

    @Autowired
    private ChargingPileMapper chargingPileMapper;

    @Override
    public PageResult<ChargingPile> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<ChargingPile> result = chargingPileMapper.list(params);
        PageInfo<ChargingPile> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public ChargingPile getById(Long id) {
        return chargingPileMapper.getById(id);
    }

    @Override
    public int insert(ChargingPile pile) {
        return chargingPileMapper.insert(pile);
    }

    @Override
    public int update(ChargingPile pile) {
        return chargingPileMapper.update(pile);
    }

    @Override
    public int deleteById(Long id) {
        return chargingPileMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return chargingPileMapper.deleteByIds(ids);
    }
}
