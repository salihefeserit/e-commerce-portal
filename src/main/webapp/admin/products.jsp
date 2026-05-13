<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-4" style="border-bottom: 1px solid rgba(0,0,0,0.06);">
    <h2 class="custom-tile-heading"><i class="bi bi-box-seam"></i> <fmt:message key="admin.product.management" bundle="${msg}"/></h2>
    <a href="${pageContext.request.contextPath}/admin/products?action=new" class="btn-custom-blue btn-custom-small">
        <i class="bi bi-plus-circle"></i> <fmt:message key="admin.product.add" bundle="${msg}"/>
    </a>
</div>

<div class="custom-card" style="overflow: hidden;">
    <div class="table-responsive">
        <table class="table custom-table mb-0">
            <thead>
                <tr>
                    <th><fmt:message key="common.id" bundle="${msg}"/></th>
                    <th><fmt:message key="common.image" bundle="${msg}"/></th>
                    <th><fmt:message key="common.name" bundle="${msg}"/></th>
                    <th><fmt:message key="admin.product.category" bundle="${msg}"/></th>
                    <th><fmt:message key="admin.product.price" bundle="${msg}"/></th>
                    <th><fmt:message key="admin.product.stock" bundle="${msg}"/></th>
                    <th><fmt:message key="common.status" bundle="${msg}"/></th>
                    <th><fmt:message key="common.actions" bundle="${msg}"/></th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td>${product.id}</td>
                        <td><img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/40'}" style="width:40px;height:40px;object-fit:cover;" class="rounded"></td>
                        <td class="fw-bold text-truncate" style="max-width: 200px;">${product.name}</td>
                        <td>${product.category.name}</td>
                        <td><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$"/></td>
                        <td>
                            <span class="badge badge-stock ${product.stock > 0 ? 'badge-instock' : 'badge-outofstock'}">${product.stock}</span>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${product.active}">
                                    <span class="badge badge-stock badge-instock"><fmt:message key="admin.category.active.label" bundle="${msg}"/></span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-stock badge-outofstock"><fmt:message key="admin.category.passive.label" bundle="${msg}"/></span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${product.id}" class="btn-custom-outline-dark btn-custom-small" title="<fmt:message key="common.edit" bundle="${msg}"/>"><i class="bi bi-pencil"></i></a>
                            <a href="${pageContext.request.contextPath}/admin/products?action=delete&id=${product.id}" class="btn-custom-outline-dark btn-custom-small" style="color: #ff3b30; border-color: #ff3b30;" title="<fmt:message key="common.delete" bundle="${msg}"/>" onclick="return confirm('<fmt:message key="admin.product.delete.confirm" bundle="${msg}"/>');"><i class="bi bi-trash"></i></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp" />
