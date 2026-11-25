package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.FaultReport;
import com.charging.service.FaultReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/operation/fault")
public class FaultReportController {

    @Autowired
    private FaultReportService faultReportService;

    @GetMapping({"", "/list"})
    public String page() {
        return "operation/fault/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<FaultReport>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                @RequestParam(defaultValue = "10") int pageSize,
                                                @RequestParam(required = false) String reportCode,
                                                @RequestParam(required = false) Integer faultType,
                                                @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (reportCode != null && !reportCode.trim().isEmpty()) {
            params.put("reportCode", reportCode);
        }
        if (faultType != null) {
            params.put("faultType", faultType);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<FaultReport> data = faultReportService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<FaultReport> getById(@PathVariable Long id) {
        FaultReport data = faultReportService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody FaultReport faultReport) {
        faultReportService.insert(faultReport);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody FaultReport faultReport) {
        faultReportService.update(faultReport);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        faultReportService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        faultReportService.deleteByIds(ids);
        return Result.success();
    }
}
