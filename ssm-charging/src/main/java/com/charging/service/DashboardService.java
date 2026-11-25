package com.charging.service;

import java.util.Map;

public interface DashboardService {

    Map<String, Object> getAllStatistics();

    Map<String, Object> getOperatorStatistics();

    Map<String, Object> getRepairStatistics();

    Map<String, Object> getUserStatistics();
}
