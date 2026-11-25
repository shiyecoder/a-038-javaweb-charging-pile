package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.RepairOrder;
import com.charging.service.RepairOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/operation/repair")
public class RepairOrderController {

    @Autowired
    private RepairOrderService repairOrderService;

    @GetMapping({"", "/list"})
    public String page() {
        return "operation/repair/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<RepairOrder>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                @RequestParam(defaultValue = "10") int pageSize,
                                                @RequestParam(required = false) String orderCode,
                                                @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (orderCode != null && !orderCode.trim().isEmpty()) {
            params.put("orderCode", orderCode);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<RepairOrder> data = repairOrderService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<RepairOrder> getById(@PathVariable Long id) {
        RepairOrder data = repairOrderService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody RepairOrder repairOrder) {
        repairOrderService.insert(repairOrder);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody RepairOrder repairOrder) {
        repairOrderService.update(repairOrder);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        repairOrderService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        repairOrderService.deleteByIds(ids);
        return Result.success();
    }
}
