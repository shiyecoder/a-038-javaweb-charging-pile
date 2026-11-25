package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.ChargingStation;
import com.charging.mapper.ChargingStationMapper;
import com.charging.service.ChargingStationService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ChargingStationServiceImpl implements ChargingStationService {

    @Autowired
    private ChargingStationMapper chargingStationMapper;

    @Override
    public PageResult<ChargingStation> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<ChargingStation> result = chargingStationMapper.list(params);
        PageInfo<ChargingStation> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public List<ChargingStation> listAll() {
        return chargingStationMapper.getAllStations();
    }

    @Override
    public ChargingStation getById(Long id) {
        return chargingStationMapper.getById(id);
    }

    @Override
    public int insert(ChargingStation station) {
        return chargingStationMapper.insert(station);
    }

    @Override
    public int update(ChargingStation station) {
        return chargingStationMapper.update(station);
    }

    @Override
    public int deleteById(Long id) {
        return chargingStationMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return chargingStationMapper.deleteByIds(ids);
    }
}
