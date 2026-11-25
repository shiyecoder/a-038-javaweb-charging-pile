package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.SysMenu;
import com.charging.entity.SysRole;
import com.charging.service.SysMenuService;
import com.charging.service.SysRoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/system/role")
public class SysRoleController {

    @Autowired
    private SysRoleService sysRoleService;

    @Autowired
    private SysMenuService sysMenuService;

    @GetMapping({"", "/list"})
    public String page() {
        return "system/role/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<SysRole>> list(@RequestParam(defaultValue = "1") int pageNum,
                                            @RequestParam(defaultValue = "10") int pageSize,
                                            @RequestParam(required = false) String roleName,
                                            @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (roleName != null && !roleName.trim().isEmpty()) {
            params.put("roleName", roleName);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<SysRole> data = sysRoleService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<SysRole> getById(@PathVariable Long id) {
        SysRole data = sysRoleService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody SysRole role) {
        sysRoleService.insert(role);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody SysRole role) {
        sysRoleService.update(role);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        sysRoleService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        sysRoleService.deleteByIds(ids);
        return Result.success();
    }

    @GetMapping("/menuTree")
    @ResponseBody
    public Result<List<SysMenu>> getMenuTree() {
        List<SysMenu> data = sysMenuService.getMenuTree();
        return Result.success(data);
    }

    @GetMapping("/{roleId:\\d+}/menuIds")
    @ResponseBody
    public Result<List<Long>> getMenuIds(@PathVariable Long roleId) {
        List<Long> data = sysMenuService.getMenuIdsByRoleId(roleId);
        return Result.success(data);
    }

    @PostMapping("/{roleId:\\d+}/assignMenus")
    @ResponseBody
    public Result<?> assignMenus(@PathVariable Long roleId, @RequestBody List<Long> menuIds) {
        sysRoleService.assignMenus(roleId, menuIds);
        return Result.success();
    }
}
