package com.charging.interceptor;

import com.charging.entity.SysUser;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.charging.common.Result;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginInterceptor implements HandlerInterceptor {

    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        HttpSession session = request.getSession();
        SysUser user = (SysUser) session.getAttribute("loginUser");

        if (user != null) {
            return true;
        }

        // AJAX request returns JSON
        String xRequested = request.getHeader("X-Requested-With");
        if ("XMLHttpRequest".equals(xRequested)) {
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write(objectMapper.writeValueAsString(Result.error(401, "未登录或登录已过期")));
            return false;
        }

        // Normal request redirects to login page
        response.sendRedirect(request.getContextPath() + "/login");
        return false;
    }
}
