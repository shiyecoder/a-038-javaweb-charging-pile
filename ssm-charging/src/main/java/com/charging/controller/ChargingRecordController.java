package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.ChargingRecord;
import com.charging.service.ChargingRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/record")
public class ChargingRecordController {

    @Autowired
    private ChargingRecordService chargingRecordService;

    @GetMapping({"", "/list"})
    public String page() {
        return "record/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<ChargingRecord>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                   @RequestParam(defaultValue = "10") int pageSize,
                                                   @RequestParam(required = false) String recordCode,
                                                   @RequestParam(required = false) Long stationId,
                                                   @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (recordCode != null && !recordCode.trim().isEmpty()) {
            params.put("recordCode", recordCode);
        }
        if (stationId != null) {
            params.put("stationId", stationId);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<ChargingRecord> data = chargingRecordService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<ChargingRecord> getById(@PathVariable Long id) {
        ChargingRecord data = chargingRecordService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody ChargingRecord record) {
        chargingRecordService.insert(record);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody ChargingRecord record) {
        chargingRecordService.update(record);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        chargingRecordService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        chargingRecordService.deleteByIds(ids);
        return Result.success();
    }
}
