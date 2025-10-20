<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Respuesta</title>
    </head>
    <body>
        <jsp:useBean id="myBean" scope="session" class="co.edu.unipiloto.jsp.NameHandler" />
        <jsp:setProperty name="myBean" property="*" />
        <jsp:useBean id="clock" class="java.util.Date" scope="page" />

        <fmt:formatDate value="${clock}" pattern="H" var="hourStr" />
        <c:set var="hour" value="${hourStr}" />


        <c:choose>
            <c:when test="${hour lt 12}">
                <c:set var="greeting" value="Buenos días" />
            </c:when>
            <c:when test="${hour lt 19}">
                <c:set var="greeting" value="Buenas tardes" />
            </c:when>
            <c:otherwise>
                <c:set var="greeting" value="Buenas noches" />
            </c:otherwise>
        </c:choose>


        <h1>${greeting}, <jsp:getProperty name="myBean" property="name" />!</h1>

        <p>Tu fecha de nacimiento es: 
            <jsp:getProperty name="myBean" property="birthday" />
        </p>

        <p>Tienes 
            <jsp:getProperty name="myBean" property="age" /> años.
        </p>

        <c:if test="${myBean.age == 0}">
            <p style="color:red;">Verifica que la fecha de nacimiento sea válida.</p>
        </c:if>

        <p><a href="index.jsp">Volver al formulario</a></p>

    </body>
</html>
