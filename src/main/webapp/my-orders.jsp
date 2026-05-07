<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />

<h2 class="mb-4"><i class="bi bi-box-seam"></i> My Orders</h2>

<c:if test="${param.success != null}">
    <div class="alert alert-success">${param.success}</div>
</c:if>

<c:choose>
    <c:when test="${not empty orders}">
        <div class="table-responsive">
            <table class="table table-hover table-bordered shadow-sm bg-white">
                <thead class="table-dark">
                    <tr>
                        <th>Order ID</th>
                        <th>Date</th>
                        <th>Total Amount</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="order" items="${orders}">
                        <tr>
                            <td>#${order.id}</td>
                            <td><fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy HH:mm"/></td>
                            <td class="fw-bold"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="$"/></td>
                            <td>
                                <c:choose>
                                    <c:when test="${order.status == 'Pending'}">
                                        <span class="badge bg-warning text-dark">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Processing'}">
                                        <span class="badge bg-info text-dark">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Shipped'}">
                                        <span class="badge bg-primary">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Completed'}">
                                        <span class="badge bg-success">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Canceled'}">
                                        <span class="badge bg-danger">${order.status}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">${order.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:when>
    <c:otherwise>
        <div class="text-center py-5">
            <i class="bi bi-emoji-frown display-1 text-muted mb-3"></i>
            <h3 class="text-muted">You have no orders yet.</h3>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">Start Shopping</a>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="includes/footer.jsp" />
