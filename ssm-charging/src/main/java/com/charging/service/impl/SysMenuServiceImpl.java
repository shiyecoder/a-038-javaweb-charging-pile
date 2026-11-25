package com.charging.service.impl;

import com.charging.entity.SysMenu;
import com.charging.entity.SysRole;
import com.charging.mapper.SysMenuMapper;
import com.charging.mapper.SysRoleMapper;
import com.charging.mapper.SysRoleMenuMapper;
import com.charging.service.SysMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class SysMenuServiceImpl implements SysMenuService {

    @Autowired
    private SysMenuMapper sysMenuMapper;

    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Autowired
    private SysRoleMenuMapper sysRoleMenuMapper;

    @Override
    public List<SysMenu> list(Map<String, Object> params) {
        return sysMenuMapper.list(params);
    }

    @Override
    public List<SysMenu> getMenuTree() {
        List<SysMenu> allMenus = sysMenuMapper.getMenuTree();
        return buildTree(allMenus);
    }

    @Override
    public SysMenu getById(Long id) {
        return sysMenuMapper.getById(id);
    }

    @Override
    public int insert(SysMenu menu) {
        return sysMenuMapper.insert(menu);
    }

    @Override
    public int update(SysMenu menu) {
        return sysMenuMapper.update(menu);
    }

    @Override
    public int deleteById(Long id) {
        return sysMenuMapper.deleteById(id);
    }

    @Override
    public List<Long> getMenuIdsByRoleId(Long roleId) {
        return sysRoleMenuMapper.getMenuIdsByRoleId(roleId);
    }

    @Override
    public List<SysMenu> getMenusByUserId(Long userId) {
        List<SysRole> roles = sysRoleMapper.getRolesByUserId(userId);
        if (roles == null || roles.isEmpty()) {
            return new ArrayList<>();
        }
        List<Long> roleIds = roles.stream().map(SysRole::getId).collect(Collectors.toList());
        List<SysMenu> menus = sysMenuMapper.getMenusByRoleIds(roleIds);
        menus = menus.stream()
                .filter(m -> m.getVisible() != null && m.getVisible() == 1)
                .filter(m -> m.getStatus() != null && m.getStatus() == 1)
                .collect(Collectors.toList());
        return buildTree(menus);
    }

    private List<SysMenu> buildTree(List<SysMenu> menus) {
        List<SysMenu> roots = menus.stream()
                .filter(m -> m.getParentId() == null || m.getParentId() == 0)
                .collect(Collectors.toList());
        for (SysMenu root : roots) {
            root.setChildren(findChildren(root, menus));
        }
        return roots;
    }

    private List<SysMenu> findChildren(SysMenu parent, List<SysMenu> allMenus) {
        List<SysMenu> children = allMenus.stream()
                .filter(m -> parent.getId().equals(m.getParentId()))
                .collect(Collectors.toList());
        for (SysMenu child : children) {
            child.setChildren(findChildren(child, allMenus));
        }
        return children;
    }
}
