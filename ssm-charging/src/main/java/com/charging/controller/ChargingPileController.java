package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.ChargingPile;
import com.charging.entity.ChargingStation;
import com.charging.service.ChargingPileService;
import com.charging.service.ChargingStationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/pile")
public class ChargingPileController {

    @Autowired
    private ChargingPileService chargingPileService;

    @Autowired
    private ChargingStationService chargingStationService;

    @GetMapping({"", "/list"})
    public String page() {
        return "pile/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<ChargingPile>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                 @RequestParam(defaultValue = "10") int pageSize,
                                                 @RequestParam(required = false) String pileCode,
                                                 @RequestParam(required = false) Long stationId,
                                                 @RequestParam(required = false) Integer pileType,
                                                 @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (pileCode != null && !pileCode.trim().isEmpty()) {
            params.put("pileCode", pileCode);
        }
        if (stationId != null) {
            params.put("stationId", stationId);
        }
        if (pileType != null) {
            params.put("pileType", pileType);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<ChargingPile> data = chargingPileService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/stations")
    @ResponseBody
    public Result<List<ChargingStation>> getStations() {
        List<ChargingStation> data = chargingStationService.listAll();
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<ChargingPile> getById(@PathVariable Long id) {
        ChargingPile data = chargingPileService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody ChargingPile pile) {
        chargingPileService.insert(pile);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody ChargingPile pile) {
        chargingPileService.update(pile);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        chargingPileService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        chargingPileService.deleteByIds(ids);
        return Result.success();
    }
}
