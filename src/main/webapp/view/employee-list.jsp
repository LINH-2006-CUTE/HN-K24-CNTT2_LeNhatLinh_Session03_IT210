<%--
  Created by IntelliJ IDEA.
  User: h
  Date: 07/04/2026
  Time: 7:23 SA
  To change this template use File | Settings | File Templates.
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Danh sách nhân viên</title>

</head>
<body>
<h2 style="text-align: center;">DANH SÁCH NHÂN VIÊN</h2>
<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Họ và tên</th>
        <th>Phòng ban</th>
        <th>Lương</th>
        <th>Đánh giá</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="emp" items="${employeeList}">
        <tr>
            <td>${emp.id}</td>
            <td>${emp.fullName}</td>
            <td>${emp.department}</td>
            <td>${emp.salary}</td>
            <td>
                <c:choose>
                    <c:when test="${emp.salary >= 10000}">
                        <b>Mức lương cao</b>>
                    </c:when>
                    <c:otherwise>
                        <b>Mức lương cơ bản</b>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
