package com.charging.mapper;

import com.charging.entity.ChargingPile;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface ChargingPileMapper {

    List<ChargingPile> list(Map<String, Object> params);

    ChargingPile getById(Long id);

    int insert(ChargingPile chargingPile);

    int update(ChargingPile chargingPile);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    List<Map<String, Object>> countByStatus();

    List<Map<String, Object>> countByType();
}
