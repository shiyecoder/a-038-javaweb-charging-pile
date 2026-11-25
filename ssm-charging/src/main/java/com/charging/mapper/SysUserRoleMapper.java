package com.charging.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface SysUserRoleMapper {

    int insert(@Param("userId") Long userId, @Param("roleId") Long roleId);

    int insertBatch(@Param("userId") Long userId, @Param("roleIds") List<Long> roleIds);

    int deleteByUserId(Long userId);
}
