package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.OperatingCost;
import com.charging.service.OperatingCostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/cost")
public class OperatingCostController {

    @Autowired
    private OperatingCostService operatingCostService;

    @GetMapping({"", "/list"})
    public String page() {
        return "cost/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<OperatingCost>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                  @RequestParam(defaultValue = "10") int pageSize,
                                                  @RequestParam(required = false) Long stationId,
                                                  @RequestParam(required = false) Integer costType) {
        Map<String, Object> params = new HashMap<>();
        if (stationId != null) {
            params.put("stationId", stationId);
        }
        if (costType != null) {
            params.put("costType", costType);
        }
        PageResult<OperatingCost> data = operatingCostService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<OperatingCost> getById(@PathVariable Long id) {
        OperatingCost data = operatingCostService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody OperatingCost cost) {
        operatingCostService.insert(cost);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody OperatingCost cost) {
        operatingCostService.update(cost);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        operatingCostService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        operatingCostService.deleteByIds(ids);
        return Result.success();
    }
}
