<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Funcionario"%>
<%@page import="modelo.Funcionario"%>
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
            <%
                Object object = request.getAttribute("sucesso");
                if (object != null) {
                    String sucesso = (String) object;
                    out.print(sucesso);
                }
            %>
        </fieldset>
        <%
            Object listaObjeto = request.getAttribute("lista");
            if (listaObjeto != null) {
        %>
        <div id="table">
            <table border="solid">
                <%
                        ArrayList<Funcionario> lista
                                = (ArrayList<Funcionario>) listaObjeto;
                        out.print("<th>Nome</th><th>Cargo</th><th>Salário</th><tr>");
                        for (Funcionario f : lista) {
                            out.print("<td>");
                            out.print(f.getNome());
                            out.print("</td>");
                            out.print("<td>");
                            out.print(f.getCargo());
                            out.print("</td>");
                            out.print("<td>");
                            out.print(f.getSal());
                            out.print("</td><tr>");

                        }
                    }
                %>
            </table>
        </div>
    </body>
</html>
