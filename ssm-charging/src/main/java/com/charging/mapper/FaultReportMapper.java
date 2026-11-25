package com.charging.mapper;

import com.charging.entity.FaultReport;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface FaultReportMapper {

    List<FaultReport> list(Map<String, Object> params);

    FaultReport getById(Long id);

    int insert(FaultReport faultReport);

    int update(FaultReport faultReport);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    int countTotal();

    int countByStatusValue(@Param("status") int status);

    List<Map<String, Object>> countGroupByFaultType();

    List<Map<String, Object>> recentFaults(@Param("limit") int limit);
}
