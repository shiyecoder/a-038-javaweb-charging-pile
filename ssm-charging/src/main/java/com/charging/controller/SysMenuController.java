package com.charging.controller;

import com.charging.common.Result;
import com.charging.entity.SysMenu;
import com.charging.service.SysMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/system/menu")
public class SysMenuController {

    @Autowired
    private SysMenuService sysMenuService;

    @GetMapping({"", "/list"})
    public String page() {
        return "system/menu/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<List<SysMenu>> list(@RequestParam(required = false) String menuName) {
        Map<String, Object> params = new HashMap<>();
        if (menuName != null && !menuName.trim().isEmpty()) {
            params.put("menuName", menuName);
        }
        List<SysMenu> data = sysMenuService.list(params);
        return Result.success(data);
    }

    @GetMapping("/tree")
    @ResponseBody
    public Result<List<SysMenu>> getMenuTree() {
        List<SysMenu> data = sysMenuService.getMenuTree();
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<SysMenu> getById(@PathVariable Long id) {
        SysMenu data = sysMenuService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody SysMenu menu) {
        sysMenuService.insert(menu);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody SysMenu menu) {
        sysMenuService.update(menu);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        sysMenuService.deleteById(id);
        return Result.success();
    }
}
