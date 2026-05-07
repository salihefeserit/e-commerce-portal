<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
    <h2 class="text-dark"><i class="bi bi-cart-check"></i> Order Management</h2>
</div>

<div class="table-responsive bg-white rounded shadow-sm p-3">
    <table class="table table-striped table-hover align-middle">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>Customer Name</th>
                <th>Date</th>
                <th>Total Amount</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="order" items="${orders}">
                <tr>
                    <td class="fw-bold">#${order.id}</td>
                    <td>${order.user.fullName}<br><small class="text-muted">${order.user.email}</small></td>
                    <td><fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy HH:mm"/></td>
                    <td class="fw-bold"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="$"/></td>
                    <td>
                        <form action="${pageContext.request.contextPath}/admin/orders" method="post" class="d-flex align-items-center">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="id" value="${order.id}">
                            <select name="status" class="form-select form-select-sm w-auto me-2" onchange="this.form.submit()">
                                <option value="Pending" ${order.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                <option value="Processing" ${order.status == 'Processing' ? 'selected' : ''}>Processing</option>
                                <option value="Shipped" ${order.status == 'Shipped' ? 'selected' : ''}>Shipped</option>
                                <option value="Completed" ${order.status == 'Completed' ? 'selected' : ''}>Completed</option>
                                <option value="Canceled" ${order.status == 'Canceled' ? 'selected' : ''}>Canceled</option>
                            </select>
                        </form>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/orders?action=view&id=${order.id}" class="btn btn-sm btn-outline-info" title="View Details"><i class="bi bi-eye"></i> Details</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<jsp:include page="footer.jsp" />
