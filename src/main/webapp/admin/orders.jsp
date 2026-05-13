<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-4" style="border-bottom: 1px solid rgba(0,0,0,0.06);">
    <h2 class="custom-tile-heading"><i class="bi bi-cart-check"></i> <fmt:message key="admin.order.management" bundle="${msg}"/></h2>
</div>

<div class="custom-card" style="overflow: hidden;">
    <div class="table-responsive">
        <table class="table custom-table mb-0">
            <thead>
                <tr>
                    <th><fmt:message key="orders.id" bundle="${msg}"/></th>
                    <th><fmt:message key="admin.order.customer" bundle="${msg}"/></th>
                    <th><fmt:message key="orders.date" bundle="${msg}"/></th>
                    <th><fmt:message key="orders.total" bundle="${msg}"/></th>
                    <th><fmt:message key="orders.status" bundle="${msg}"/></th>
                    <th><fmt:message key="common.actions" bundle="${msg}"/></th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="order" items="${orders}">
                    <tr>
                        <td class="fw-bold">#${order.id}</td>
                        <td>${order.user.fullName}<br><small class="custom-micro" style="color: var(--custom-text-tertiary);">${order.user.email}</small></td>
                        <td><fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy HH:mm"/></td>
                        <td class="fw-bold"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="$"/></td>
                        <td>
                            <form action="${pageContext.request.contextPath}/admin/orders" method="post" class="d-flex align-items-center custom-form">
                                <input type="hidden" name="action" value="updateStatus">
                                <input type="hidden" name="id" value="${order.id}">
                                <select name="status" class="form-select form-select-sm w-auto" onchange="this.form.submit()" style="font-size: 13px; border-radius: 8px;">
                                    <option value="Pending" ${order.status == 'Pending' ? 'selected' : ''}><fmt:message key="status.Pending" bundle="${msg}"/></option>
                                    <option value="Processing" ${order.status == 'Processing' ? 'selected' : ''}><fmt:message key="status.Processing" bundle="${msg}"/></option>
                                    <option value="Shipped" ${order.status == 'Shipped' ? 'selected' : ''}><fmt:message key="status.Shipped" bundle="${msg}"/></option>
                                    <option value="Completed" ${order.status == 'Completed' ? 'selected' : ''}><fmt:message key="status.Completed" bundle="${msg}"/></option>
                                    <option value="Canceled" ${order.status == 'Canceled' ? 'selected' : ''}><fmt:message key="status.Canceled" bundle="${msg}"/></option>
                                </select>
                            </form>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/orders?action=view&id=${order.id}" class="btn-custom-outline-dark btn-custom-small" title="<fmt:message key="orders.detail" bundle="${msg}"/>"><i class="bi bi-eye"></i> <fmt:message key="orders.detail" bundle="${msg}"/></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp" />
