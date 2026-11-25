package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.ChargingOrder;
import com.charging.service.ChargingOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/order")
public class ChargingOrderController {

    @Autowired
    private ChargingOrderService chargingOrderService;

    @GetMapping({"", "/list"})
    public String page() {
        return "order/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<ChargingOrder>> list(@RequestParam(defaultValue = "1") int pageNum,
                                                  @RequestParam(defaultValue = "10") int pageSize,
                                                  @RequestParam(required = false) String orderCode,
                                                  @RequestParam(required = false) Integer orderStatus) {
        Map<String, Object> params = new HashMap<>();
        if (orderCode != null && !orderCode.trim().isEmpty()) {
            params.put("orderCode", orderCode);
        }
        if (orderStatus != null) {
            params.put("orderStatus", orderStatus);
        }
        PageResult<ChargingOrder> data = chargingOrderService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<ChargingOrder> getById(@PathVariable Long id) {
        ChargingOrder data = chargingOrderService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody ChargingOrder order) {
        chargingOrderService.insert(order);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody ChargingOrder order) {
        chargingOrderService.update(order);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        chargingOrderService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        chargingOrderService.deleteByIds(ids);
        return Result.success();
    }
}
