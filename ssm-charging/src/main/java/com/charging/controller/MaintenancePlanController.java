package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.MaintenancePlan;
import com.charging.service.MaintenancePlanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/operation/maintenance")
public class MaintenancePlanController {

    @Autowired
    private MaintenancePlanService maintenancePlanService;

    @GetMapping({"", "/list"})
    public String page() {
        return "operation/maintenance/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<MaintenancePlan>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                    @RequestParam(defaultValue = "10") int pageSize,
                                                    @RequestParam(required = false) String planName,
                                                    @RequestParam(required = false) Integer maintenanceType,
                                                    @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (planName != null && !planName.trim().isEmpty()) {
            params.put("planName", planName);
        }
        if (maintenanceType != null) {
            params.put("maintenanceType", maintenanceType);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<MaintenancePlan> data = maintenancePlanService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<MaintenancePlan> getById(@PathVariable Long id) {
        MaintenancePlan data = maintenancePlanService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody MaintenancePlan maintenancePlan) {
        maintenancePlanService.insert(maintenancePlan);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody MaintenancePlan maintenancePlan) {
        maintenancePlanService.update(maintenancePlan);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        maintenancePlanService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        maintenancePlanService.deleteByIds(ids);
        return Result.success();
    }
}
