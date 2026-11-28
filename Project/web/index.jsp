<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Cadastro</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="estilo.css">
    </head>
    <body>
        <fieldset>
            <legend>Cadastro de Funcionário</legend>
            <form method="post" action="controle">
                <p>Nome</p>
                <p><input type="text" name="nome" required></p>
                <p>Cargo</p>
                <p><input type="text" name="cargo" required></p>
                <p>Salário</p>
                <p><input type="number" step="0.01" name="sal" required></p>
                <p><input type="submit" value="CADASTRAR"></p>
            </form>
            <c:out value="${sucesso}"/>
        </fieldset>
        <c:if test="${not empty lista}">
            <table>
                <thead><tr><th>Nome</th><th>Cargo</th><th>Salário</th></tr></thead>
                <tbody>
                    <c:forEach var="employee" items="${lista}">
                        <tr>
                            <td><c:out value="${employee.nome}"/></td>
                            <td><c:out value="${employee.cargo}"/></td>
                            <td><c:out value="${employee.sal}"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
    </body>
</html>
