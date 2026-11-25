package com.charging.service;

import com.charging.common.PageResult;
import com.charging.dto.ChangePasswordDTO;
import com.charging.dto.RegisterDTO;
import com.charging.entity.SysUser;

import java.util.List;
import java.util.Map;

public interface SysUserService {

    PageResult<SysUser> list(Map<String, Object> params, int pageNum, int pageSize);

    SysUser getById(Long id);

    int insert(SysUser user);

    int update(SysUser user);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);

    int resetPassword(Long id);

    SysUser login(String username, String password);

    int register(RegisterDTO dto);

    int updateProfile(SysUser user);

    int changePassword(Long userId, ChangePasswordDTO dto);

    int uploadAvatar(Long userId, String avatarPath);
}
