package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.SysRole;
import com.charging.mapper.SysRoleMapper;
import com.charging.mapper.SysRoleMenuMapper;
import com.charging.service.SysRoleService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class SysRoleServiceImpl implements SysRoleService {

    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Autowired
    private SysRoleMenuMapper sysRoleMenuMapper;

    @Override
    public PageResult<SysRole> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<SysRole> result = sysRoleMapper.list(params);
        PageInfo<SysRole> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public List<SysRole> listAll() {
        return sysRoleMapper.getAllRoles();
    }

    @Override
    public SysRole getById(Long id) {
        return sysRoleMapper.getById(id);
    }

    @Override
    public int insert(SysRole role) {
        return sysRoleMapper.insert(role);
    }

    @Override
    public int update(SysRole role) {
        return sysRoleMapper.update(role);
    }

    @Override
    public int deleteById(Long id) {
        return sysRoleMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return sysRoleMapper.deleteByIds(ids);
    }

    @Override
    public void assignMenus(Long roleId, List<Long> menuIds) {
        sysRoleMenuMapper.deleteByRoleId(roleId);
        if (menuIds != null && !menuIds.isEmpty()) {
            sysRoleMenuMapper.insertBatch(roleId, menuIds);
        }
    }
}
