<%-- 
    Document   : erro
    Created on : 08/09/2020, 21:26:20
    Author     : Gerson
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Página de erro</title>
        <link rel="stylesheet" href="estilo.css">
    </head>
    <body>
        <div id="erro">
            <c:out value="${erro}"/>
        </div>
    </body>
</html>
