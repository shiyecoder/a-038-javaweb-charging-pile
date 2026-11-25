package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.SysRole;

import java.util.List;
import java.util.Map;

public interface SysRoleService {

    PageResult<SysRole> list(Map<String, Object> params, int pageNum, int pageSize);

    List<SysRole> listAll();

    SysRole getById(Long id);

    int insert(SysRole role);

    int update(SysRole role);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);

    void assignMenus(Long roleId, List<Long> menuIds);
}
