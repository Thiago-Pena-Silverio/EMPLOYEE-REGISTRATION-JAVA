<%-- 
    Document   : erro
    Created on : 08/09/2020, 21:26:20
    Author     : Gerson
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Página de erro</title>
        <link rel="stylesheet" href="estilo.css">
    </head>
    <body>
        <div id="erro">
            <%
                String erro = (String) request.getAttribute("erro");
                out.print("====="+erro+"======");
            %>
        </div>
    </body>
</html>
