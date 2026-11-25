package com.charging.controller;

import com.charging.common.Result;
import com.charging.entity.SysRole;
import com.charging.entity.SysUser;
import com.charging.service.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class DashboardController {

    @Autowired
    private DashboardService dashboardService;

    @GetMapping("/dashboard")
    public String page(HttpSession session) {
        String roleKey = getTopRoleKey(session);
        switch (roleKey) {
            case "admin":
                return "dashboard";
            case "operator":
                return "dashboard_operator";
            case "repairman":
                return "dashboard_repair";
            default:
                return "dashboard_user";
        }
    }

    @GetMapping("/dashboard/statistics")
    @ResponseBody
    public Result<Map<String, Object>> getStatistics() {
        Map<String, Object> data = dashboardService.getAllStatistics();
        return Result.success(data);
    }

    @GetMapping("/dashboard/operator")
    @ResponseBody
    public Result<Map<String, Object>> getOperatorStatistics() {
        Map<String, Object> data = dashboardService.getOperatorStatistics();
        return Result.success(data);
    }

    @GetMapping("/dashboard/repair")
    @ResponseBody
    public Result<Map<String, Object>> getRepairStatistics() {
        Map<String, Object> data = dashboardService.getRepairStatistics();
        return Result.success(data);
    }

    @GetMapping("/dashboard/user")
    @ResponseBody
    public Result<Map<String, Object>> getUserStatistics() {
        Map<String, Object> data = dashboardService.getUserStatistics();
        return Result.success(data);
    }

    /**
     * 获取当前用户最高优先级的角色key
     * 优先级: admin > operator > repairman > user
     */
    private String getTopRoleKey(HttpSession session) {
        SysUser user = (SysUser) session.getAttribute("loginUser");
        if (user == null || user.getRoles() == null || user.getRoles().isEmpty()) {
            return "user";
        }
        List<SysRole> roles = user.getRoles();
        for (SysRole r : roles) {
            if ("admin".equals(r.getRoleKey())) return "admin";
        }
        for (SysRole r : roles) {
            if ("operator".equals(r.getRoleKey())) return "operator";
        }
        for (SysRole r : roles) {
            if ("repairman".equals(r.getRoleKey())) return "repairman";
        }
        return "user";
    }
}
