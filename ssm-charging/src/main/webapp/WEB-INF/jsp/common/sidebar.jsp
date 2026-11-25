<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="currentPath" value="${requestScope['javax.servlet.forward.request_uri']}"/>

<!-- Sidebar -->
<div class="sidebar-container" id="sidebarContainer">
    <div class="logo-wrapper">
        <span class="logo-title">电车充电桩管理系统</span>
        <span class="logo-icon-only" style="display:none;"><i class="bi bi-ev-station"></i></span>
    </div>
    <div class="sidebar-menu" id="sidebarMenu">
        <!-- Fixed Dashboard -->
        <a href="${ctx}/dashboard" class="menu-item ${param.currentMenu == 'dashboard' ? 'active' : ''}">
            <i class="bi bi-house-door"></i><span>首页</span>
        </a>

        <c:forEach var="menu" items="${sessionScope.userMenus}">
            <c:if test="${menu.visible == 1 && menu.menuType != 2 && menu.path != '/dashboard'}">
                <%-- Count visible non-button children --%>
                <c:set var="visibleChildCount" value="0"/>
                <c:if test="${not empty menu.children}">
                    <c:forEach var="tmpChild" items="${menu.children}">
                        <c:if test="${tmpChild.visible == 1 && tmpChild.menuType != 2}">
                            <c:set var="visibleChildCount" value="${visibleChildCount + 1}"/>
                        </c:if>
                    </c:forEach>
                </c:if>
                <c:choose>
                    <c:when test="${visibleChildCount > 0}">
                        <div class="sub-menu">
                            <div class="sub-menu-title" onclick="toggleSubMenu(this)">
                                <div class="menu-left">
                                    <i class="bi bi-${not empty menu.icon ? menu.icon : 'folder'}"></i>
                                    <span>${menu.menuName}</span>
                                </div>
                                <i class="bi bi-chevron-right arrow"></i>
                            </div>
                            <div class="sub-menu-body" style="max-height:0;">
                                <c:forEach var="child" items="${menu.children}">
                                    <c:if test="${child.visible == 1 && child.menuType != 2}">
                                        <a href="${ctx}${child.path}" class="menu-item ${param.currentMenu == child.path ? 'active' : ''}">
                                            <i class="bi bi-${not empty child.icon ? child.icon : 'circle'}"></i>
                                            <span>${child.menuName}</span>
                                        </a>
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${ctx}${menu.path}" class="menu-item ${param.currentMenu == menu.path ? 'active' : ''}">
                            <i class="bi bi-${not empty menu.icon ? menu.icon : 'circle'}"></i>
                            <span>${menu.menuName}</span>
                        </a>
                    </c:otherwise>
                </c:choose>
            </c:if>
        </c:forEach>
    </div>
</div>

<!-- Main Wrapper -->
<div class="main-wrapper" id="mainWrapper">
    <!-- Header Bar -->
    <div class="header-bar">
        <div class="left-section">
            <button class="toggle-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button>
            <span class="breadcrumb-nav">${param.pageTitle}</span>
        </div>
        <div class="right-section">
            <div class="user-info dropdown">
                <div class="d-flex align-items-center gap-2" data-bs-toggle="dropdown" style="cursor:pointer;">
                    <div class="avatar">
                        <c:choose>
                            <c:when test="${not empty sessionScope.loginUser.avatar}">
                                <img src="${ctx}${sessionScope.loginUser.avatar}" alt="avatar">
                            </c:when>
                            <c:otherwise>
                                ${sessionScope.loginUser.realName != null ? sessionScope.loginUser.realName.substring(0,1) : 'U'}
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <span class="d-none d-md-inline">${sessionScope.loginUser.realName}</span>
                    <i class="bi bi-chevron-down" style="font-size:12px;"></i>
                </div>
                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="${ctx}/personal"><i class="bi bi-person me-2"></i>个人中心</a></li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item text-danger" href="${ctx}/logout"><i class="bi bi-box-arrow-right me-2"></i>退出登录</a></li>
                </ul>
            </div>
        </div>
    </div>

    <!-- Content Area -->
    <div class="app-main">
