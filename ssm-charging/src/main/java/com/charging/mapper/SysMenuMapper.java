package com.charging.mapper;

import com.charging.entity.SysMenu;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface SysMenuMapper {

    List<SysMenu> list(Map<String, Object> params);

    SysMenu getById(Long id);

    List<SysMenu> getMenuTree();

    List<SysMenu> getMenusByRoleIds(@Param("roleIds") List<Long> roleIds);

    int insert(SysMenu sysMenu);

    int update(SysMenu sysMenu);

    int deleteById(Long id);
}
