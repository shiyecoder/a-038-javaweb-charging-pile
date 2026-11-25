package com.charging.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface SysRoleMenuMapper {

    int insertBatch(@Param("roleId") Long roleId, @Param("menuIds") List<Long> menuIds);

    int deleteByRoleId(Long roleId);

    List<Long> getMenuIdsByRoleId(Long roleId);
}
