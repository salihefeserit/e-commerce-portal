<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-4" style="border-bottom: 1px solid rgba(0,0,0,0.06);">
    <h1 class="custom-tile-heading"><fmt:message key="admin.dashboard.title" bundle="${msg}"/></h1>
</div>

<div class="row g-4 mb-4">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card custom-dashboard-card h-100" style="background: var(--accent-blue); color: #fff;">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6><fmt:message key="admin.total.products" bundle="${msg}"/></h6>
                        <h2>${productCount}</h2>
                    </div>
                    <i class="bi bi-box-seam display-4 opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card custom-dashboard-card h-100" style="background: #30d158; color: #fff;">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6><fmt:message key="admin.total.categories" bundle="${msg}"/></h6>
                        <h2>${categoryCount}</h2>
                    </div>
                    <i class="bi bi-tags display-4 opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card custom-dashboard-card h-100" style="background: #ff9f0a; color: #fff;">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6><fmt:message key="admin.total.orders" bundle="${msg}"/></h6>
                        <h2>${orderCount}</h2>
                    </div>
                    <i class="bi bi-cart-check display-4 opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card custom-dashboard-card h-100" style="background: #5856d6; color: #fff;">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6><fmt:message key="admin.total.users" bundle="${msg}"/></h6>
                        <h2>${userCount}</h2>
                    </div>
                    <i class="bi bi-people display-4 opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
