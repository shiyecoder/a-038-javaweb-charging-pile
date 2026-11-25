package com.charging.service;

import com.charging.entity.SysMenu;

import java.util.List;
import java.util.Map;

public interface SysMenuService {

    List<SysMenu> list(Map<String, Object> params);

    List<SysMenu> getMenuTree();

    SysMenu getById(Long id);

    int insert(SysMenu menu);

    int update(SysMenu menu);

    int deleteById(Long id);

    List<Long> getMenuIdsByRoleId(Long roleId);

    List<SysMenu> getMenusByUserId(Long userId);
}
