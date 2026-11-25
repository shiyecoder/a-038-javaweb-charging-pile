package com.charging.mapper;

import com.charging.entity.ChargingRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface ChargingRecordMapper {

    List<ChargingRecord> list(Map<String, Object> params);

    ChargingRecord getById(Long id);

    int insert(ChargingRecord chargingRecord);

    int update(ChargingRecord chargingRecord);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    List<Map<String, Object>> getRecentDaysChargeQuantity(@Param("days") int days);
}
