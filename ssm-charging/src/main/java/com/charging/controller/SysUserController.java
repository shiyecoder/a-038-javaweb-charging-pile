package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.SysRole;
import com.charging.entity.SysUser;
import com.charging.service.SysRoleService;
import com.charging.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/system/user")
public class SysUserController {

    @Autowired
    private SysUserService sysUserService;

    @Autowired
    private SysRoleService sysRoleService;

    @GetMapping({"", "/list"})
    public String page() {
        return "system/user/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<SysUser>> list(@RequestParam(defaultValue = "1") int pageNum,
                                            @RequestParam(defaultValue = "10") int pageSize,
                                            @RequestParam(required = false) String username,
                                            @RequestParam(required = false) String phone,
                                            @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (username != null && !username.trim().isEmpty()) {
            params.put("username", username);
        }
        if (phone != null && !phone.trim().isEmpty()) {
            params.put("phone", phone);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<SysUser> data = sysUserService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/roles")
    @ResponseBody
    public Result<List<SysRole>> getAllRoles() {
        List<SysRole> data = sysRoleService.listAll();
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<SysUser> getById(@PathVariable Long id) {
        SysUser data = sysUserService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody SysUser user) {
        sysUserService.insert(user);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody SysUser user) {
        sysUserService.update(user);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        sysUserService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        sysUserService.deleteByIds(ids);
        return Result.success();
    }

    @PutMapping("/resetPassword/{id:\\d+}")
    @ResponseBody
    public Result<?> resetPassword(@PathVariable Long id) {
        sysUserService.resetPassword(id);
        return Result.success();
    }
}
