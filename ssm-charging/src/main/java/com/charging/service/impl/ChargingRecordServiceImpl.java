package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.ChargingRecord;
import com.charging.mapper.ChargingRecordMapper;
import com.charging.service.ChargingRecordService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ChargingRecordServiceImpl implements ChargingRecordService {

    @Autowired
    private ChargingRecordMapper chargingRecordMapper;

    @Override
    public PageResult<ChargingRecord> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<ChargingRecord> result = chargingRecordMapper.list(params);
        PageInfo<ChargingRecord> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public ChargingRecord getById(Long id) {
        return chargingRecordMapper.getById(id);
    }

    @Override
    public int insert(ChargingRecord record) {
        return chargingRecordMapper.insert(record);
    }

    @Override
    public int update(ChargingRecord record) {
        return chargingRecordMapper.update(record);
    }

    @Override
    public int deleteById(Long id) {
        return chargingRecordMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return chargingRecordMapper.deleteByIds(ids);
    }
}
