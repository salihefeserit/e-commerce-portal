<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<h2 class="custom-tile-heading mb-4"><i class="bi bi-box-seam"></i> <fmt:message key="orders.title" bundle="${msg}"/></h2>

<c:if test="${param.success != null}">
    <div class="alert alert-success"><fmt:message key="orders.success" bundle="${msg}"/></div>
</c:if>

<c:choose>
    <c:when test="${not empty orders}">
        <div class="custom-card" style="overflow: hidden;">
            <div class="table-responsive">
                <table class="table custom-table mb-0">
                    <thead>
                        <tr>
                            <th><fmt:message key="orders.id" bundle="${msg}"/></th>
                            <th><fmt:message key="orders.date" bundle="${msg}"/></th>
                            <th><fmt:message key="orders.total" bundle="${msg}"/></th>
                            <th><fmt:message key="orders.status" bundle="${msg}"/></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td class="fw-bold">#${order.id}</td>
                                <td><fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy HH:mm"/></td>
                                <td class="fw-bold"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="$"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 'Pending'}">
                                            <span class="badge badge-stock badge-status-Pending"><fmt:message key="status.Pending" bundle="${msg}"/></span>
                                        </c:when>
                                        <c:when test="${order.status == 'Processing'}">
                                            <span class="badge badge-stock badge-status-Processing"><fmt:message key="status.Processing" bundle="${msg}"/></span>
                                        </c:when>
                                        <c:when test="${order.status == 'Shipped'}">
                                            <span class="badge badge-stock badge-status-Shipped"><fmt:message key="status.Shipped" bundle="${msg}"/></span>
                                        </c:when>
                                        <c:when test="${order.status == 'Completed'}">
                                            <span class="badge badge-stock badge-status-Completed"><fmt:message key="status.Completed" bundle="${msg}"/></span>
                                        </c:when>
                                        <c:when test="${order.status == 'Canceled'}">
                                            <span class="badge badge-stock badge-status-Canceled"><fmt:message key="status.Canceled" bundle="${msg}"/></span>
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
        </div>
    </c:when>
    <c:otherwise>
        <div class="empty-state">
            <i class="bi bi-emoji-frown d-block"></i>
            <h3><fmt:message key="orders.noorders" bundle="${msg}"/></h3>
            <a href="${pageContext.request.contextPath}/home" class="btn-custom-blue mt-3"><fmt:message key="orders.startshop" bundle="${msg}"/></a>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="includes/footer.jsp" />
