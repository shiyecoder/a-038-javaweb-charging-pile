package com.charging.mapper;

import com.charging.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface SysUserMapper {

    List<SysUser> list(Map<String, Object> params);

    SysUser getById(Long id);

    SysUser findByUsername(String username);

    int insert(SysUser sysUser);

    int update(SysUser sysUser);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    int updatePassword(@Param("id") Long id, @Param("password") String password);

    int updateAvatar(@Param("id") Long id, @Param("avatar") String avatar);
}
