package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.ChargingStation;
import com.charging.service.ChargingStationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/station")
public class ChargingStationController {

    @Autowired
    private ChargingStationService chargingStationService;

    @GetMapping({"", "/list"})
    public String page() {
        return "station/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<ChargingStation>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                    @RequestParam(defaultValue = "10") int pageSize,
                                                    @RequestParam(required = false) String stationName,
                                                    @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (stationName != null && !stationName.trim().isEmpty()) {
            params.put("stationName", stationName);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<ChargingStation> data = chargingStationService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/all")
    @ResponseBody
    public Result<List<ChargingStation>> listAll() {
        List<ChargingStation> data = chargingStationService.listAll();
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<ChargingStation> getById(@PathVariable Long id) {
        ChargingStation data = chargingStationService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody ChargingStation station) {
        chargingStationService.insert(station);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody ChargingStation station) {
        chargingStationService.update(station);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        chargingStationService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        chargingStationService.deleteByIds(ids);
        return Result.success();
    }
}
