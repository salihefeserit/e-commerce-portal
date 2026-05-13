<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-4" style="border-bottom: 1px solid rgba(0,0,0,0.06);">
    <h2 class="custom-tile-heading"><i class="bi bi-file-earmark-text"></i> <fmt:message key="admin.order.detail" bundle="${msg}"/> #${order.id}</h2>
    <a href="${pageContext.request.contextPath}/admin/orders" class="btn-custom-outline-dark btn-custom-small">
        <i class="bi bi-arrow-left"></i> <fmt:message key="admin.order.back" bundle="${msg}"/>
    </a>
</div>

<div class="row">
    <div class="col-md-4 mb-4">
        <div class="custom-card" style="overflow: hidden;">
            <div style="background: var(--primary-black); color: #fff; padding: 16px 20px;">
                <h5 class="mb-0" style="font-family: var(--font-text); font-size: 14px; font-weight: 600; letter-spacing: -0.224px;"><i class="bi bi-person"></i> <fmt:message key="admin.order.customerinfo" bundle="${msg}"/></h5>
            </div>
            <div style="padding: 20px;">
                <p class="custom-caption"><strong><fmt:message key="admin.order.name" bundle="${msg}"/></strong> ${order.user.fullName}</p>
                <p class="custom-caption"><strong><fmt:message key="admin.order.email" bundle="${msg}"/></strong> ${order.user.email}</p>
                <p class="custom-caption"><strong><fmt:message key="admin.order.phone" bundle="${msg}"/></strong> ${not empty order.user.phone ? order.user.phone : '<fmt:message key="common.na" bundle="${msg}"/>'}</p>
                <p class="custom-caption mb-0"><strong><fmt:message key="admin.order.address" bundle="${msg}"/></strong><br> ${not empty order.user.address ? order.user.address : '<fmt:message key="common.na" bundle="${msg}"/>'}</p>
            </div>
        </div>

        <div class="custom-card mt-4" style="overflow: hidden;">
            <div style="background: var(--primary-black); color: #fff; padding: 16px 20px;">
                <h5 class="mb-0" style="font-family: var(--font-text); font-size: 14px; font-weight: 600; letter-spacing: -0.224px;"><i class="bi bi-info-circle"></i> <fmt:message key="admin.order.summary" bundle="${msg}"/></h5>
            </div>
            <div style="padding: 20px;">
                <p class="custom-caption"><strong><fmt:message key="orders.date" bundle="${msg}"/>:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy HH:mm:ss"/></p>
                <p class="custom-caption"><strong><fmt:message key="orders.status" bundle="${msg}"/>:</strong> <span class="badge badge-stock badge-status-${order.status}">
                    <fmt:message key="status.${order.status}" bundle="${msg}"/>
                </span></p>
                <hr style="border-color: rgba(0,0,0,0.06);">
                <h4 class="text-end" style="font-family: var(--font-display); font-weight: 600;"><fmt:message key="common.total" bundle="${msg}"/> <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="$"/></h4>
            </div>
        </div>
    </div>

    <div class="col-md-8">
        <div class="custom-card" style="overflow: hidden;">
            <div style="background: var(--primary-black); color: #fff; padding: 16px 20px;">
                <h5 class="mb-0" style="font-family: var(--font-text); font-size: 14px; font-weight: 600; letter-spacing: -0.224px;"><i class="bi bi-bag"></i> <fmt:message key="admin.order.items" bundle="${msg}"/></h5>
            </div>
            <div class="table-responsive">
                <table class="table custom-table mb-0">
                    <thead>
                        <tr>
                            <th><fmt:message key="cart.product" bundle="${msg}"/></th>
                            <th><fmt:message key="cart.unitprice" bundle="${msg}"/></th>
                            <th><fmt:message key="cart.quantity" bundle="${msg}"/></th>
                            <th class="text-end"><fmt:message key="cart.subtotal" bundle="${msg}"/></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${order.items}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://via.placeholder.com/50'}" alt="${item.product.name}" class="rounded me-3" style="width: 50px; height: 50px; object-fit: cover; background: var(--light-gray);">
                                        <span class="fw-bold">${item.product.name}</span>
                                    </div>
                                </td>
                                <td><fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="$"/></td>
                                <td>${item.quantity}</td>
                                <td class="text-end fw-bold"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
