package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.dto.ChangePasswordDTO;
import com.charging.dto.RegisterDTO;
import com.charging.entity.SysRole;
import com.charging.entity.SysUser;
import com.charging.mapper.SysRoleMapper;
import com.charging.mapper.SysUserMapper;
import com.charging.mapper.SysUserRoleMapper;
import com.charging.service.SysUserService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.apache.commons.codec.digest.DigestUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class SysUserServiceImpl implements SysUserService {

    @Autowired
    private SysUserMapper sysUserMapper;

    @Autowired
    private SysUserRoleMapper sysUserRoleMapper;

    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Override
    public PageResult<SysUser> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<SysUser> result = sysUserMapper.list(params);
        PageInfo<SysUser> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public SysUser getById(Long id) {
        SysUser user = sysUserMapper.getById(id);
        if (user != null) {
            List<SysRole> roles = sysRoleMapper.getRolesByUserId(id);
            user.setRoles(roles);
        }
        return user;
    }

    @Override
    public int insert(SysUser user) {
        user.setPassword(DigestUtils.md5Hex(user.getPassword()));
        int rows = sysUserMapper.insert(user);
        if (user.getRoleIds() != null && !user.getRoleIds().isEmpty()) {
            sysUserRoleMapper.deleteByUserId(user.getId());
            sysUserRoleMapper.insertBatch(user.getId(), user.getRoleIds());
        }
        return rows;
    }

    @Override
    public int update(SysUser user) {
        int rows = sysUserMapper.update(user);
        sysUserRoleMapper.deleteByUserId(user.getId());
        if (user.getRoleIds() != null && !user.getRoleIds().isEmpty()) {
            sysUserRoleMapper.insertBatch(user.getId(), user.getRoleIds());
        }
        return rows;
    }

    @Override
    public int deleteById(Long id) {
        return sysUserMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return sysUserMapper.deleteByIds(ids);
    }

    @Override
    public int resetPassword(Long id) {
        String defaultPassword = DigestUtils.md5Hex("123456");
        return sysUserMapper.updatePassword(id, defaultPassword);
    }

    @Override
    public SysUser login(String username, String password) {
        SysUser user = sysUserMapper.findByUsername(username);
        if (user == null) {
            return null;
        }
        if (!user.getPassword().equals(DigestUtils.md5Hex(password))) {
            return null;
        }
        List<SysRole> roles = sysRoleMapper.getRolesByUserId(user.getId());
        user.setRoles(roles);
        return user;
    }

    @Override
    public int register(RegisterDTO dto) {
        SysUser existing = sysUserMapper.findByUsername(dto.getUsername());
        if (existing != null) {
            return -1;
        }
        SysUser user = new SysUser();
        user.setUsername(dto.getUsername());
        user.setPassword(DigestUtils.md5Hex(dto.getPassword()));
        user.setRealName(dto.getRealName());
        user.setPhone(dto.getPhone());
        return sysUserMapper.insert(user);
    }

    @Override
    public int updateProfile(SysUser user) {
        SysUser updateUser = new SysUser();
        updateUser.setId(user.getId());
        updateUser.setRealName(user.getRealName());
        updateUser.setPhone(user.getPhone());
        updateUser.setEmail(user.getEmail());
        updateUser.setGender(user.getGender());
        return sysUserMapper.update(updateUser);
    }

    @Override
    public int changePassword(Long userId, ChangePasswordDTO dto) {
        SysUser user = sysUserMapper.getById(userId);
        if (user == null) {
            return -1;
        }
        if (!user.getPassword().equals(DigestUtils.md5Hex(dto.getOldPassword()))) {
            return -2;
        }
        String newPassword = DigestUtils.md5Hex(dto.getNewPassword());
        return sysUserMapper.updatePassword(userId, newPassword);
    }

    @Override
    public int uploadAvatar(Long userId, String avatarPath) {
        return sysUserMapper.updateAvatar(userId, avatarPath);
    }
}
