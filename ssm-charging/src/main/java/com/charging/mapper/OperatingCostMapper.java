package com.charging.mapper;

import com.charging.entity.OperatingCost;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface OperatingCostMapper {

    List<OperatingCost> list(Map<String, Object> params);

    OperatingCost getById(Long id);

    int insert(OperatingCost operatingCost);

    int update(OperatingCost operatingCost);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);
}
