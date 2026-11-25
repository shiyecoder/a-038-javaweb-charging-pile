package com.charging.mapper;

import com.charging.entity.SysRole;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface SysRoleMapper {

    List<SysRole> list(Map<String, Object> params);

    SysRole getById(Long id);

    List<SysRole> getAllRoles();

    List<SysRole> getRolesByUserId(Long userId);

    int insert(SysRole sysRole);

    int update(SysRole sysRole);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);
}
