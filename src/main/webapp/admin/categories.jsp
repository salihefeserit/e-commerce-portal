<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-4" style="border-bottom: 1px solid rgba(0,0,0,0.06);">
    <h2 class="custom-tile-heading"><i class="bi bi-tags"></i> <fmt:message key="admin.category.management" bundle="${msg}"/></h2>
    <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn-custom-blue btn-custom-small">
        <i class="bi bi-plus-circle"></i> <fmt:message key="admin.category.add" bundle="${msg}"/>
    </a>
</div>

<div class="custom-card" style="overflow: hidden;">
    <div class="table-responsive">
        <table class="table custom-table mb-0">
            <thead>
                <tr>
                    <th><fmt:message key="common.id" bundle="${msg}"/></th>
                    <th><fmt:message key="common.name" bundle="${msg}"/></th>
                    <th><fmt:message key="admin.category.desc" bundle="${msg}"/></th>
                    <th><fmt:message key="common.status" bundle="${msg}"/></th>
                    <th><fmt:message key="common.actions" bundle="${msg}"/></th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="category" items="${categories}">
                    <tr>
                        <td>${category.id}</td>
                        <td class="fw-bold">${category.name}</td>
                        <td>${category.description}</td>
                        <td>
                            <c:choose>
                                <c:when test="${category.active}">
                                    <span class="badge badge-stock badge-instock"><fmt:message key="admin.category.active.label" bundle="${msg}"/></span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-stock badge-outofstock"><fmt:message key="admin.category.passive.label" bundle="${msg}"/></span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${category.id}" class="btn-custom-outline-dark btn-custom-small"><i class="bi bi-pencil"></i></a>
                            <a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${category.id}" class="btn-custom-outline-dark btn-custom-small" style="color: #ff3b30; border-color: #ff3b30;" onclick="return confirm('<fmt:message key="admin.category.delete.confirm" bundle="${msg}"/>');"><i class="bi bi-trash"></i></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp" />
