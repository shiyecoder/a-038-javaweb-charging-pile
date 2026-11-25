package com.charging.mapper;

import com.charging.entity.ChargingStation;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface ChargingStationMapper {

    List<ChargingStation> list(Map<String, Object> params);

    ChargingStation getById(Long id);

    List<ChargingStation> getAllStations();

    int insert(ChargingStation chargingStation);

    int update(ChargingStation chargingStation);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    List<Map<String, Object>> getStationRevenueRank(@Param("limit") int limit);

    int countTotal();

    int countByStatusValue(@Param("status") int status);
}
