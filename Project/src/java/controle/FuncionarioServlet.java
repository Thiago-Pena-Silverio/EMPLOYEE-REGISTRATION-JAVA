package controle;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.Funcionario;

@WebServlet(urlPatterns = "/controle")
public class FuncionarioServlet extends HttpServlet {

    private final ArrayList<Funcionario> lista = new ArrayList<>();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //Requisição
        RequestDispatcher rq = req.getRequestDispatcher("index.jsp");
        synchronized (lista) {
            req.setAttribute("lista", new ArrayList<>(lista));
        }
        rq.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        try {
//Recebendo os parâmetros
            String nome = req.getParameter("nome");
            String cargo = req.getParameter("cargo");
            float sal = Float.parseFloat(java.util.Objects.toString(req.getParameter("sal"), ""));

            //Cadastrar
            Funcionario f = new Funcionario();
            f.setNome(nome);
            f.setCargo(cargo);
            f.setSal(sal);
            synchronized (lista) {
                lista.add(f);
                req.setAttribute("lista", new ArrayList<>(lista));
            }
            //Enviando mensagem de sucesso!
            RequestDispatcher rq = req.getRequestDispatcher("index.jsp");
            req.setAttribute("sucesso", "Cadastro realizado!");
            rq.forward(req, resp);
        } catch (IllegalArgumentException e) {
            RequestDispatcher rq = req.getRequestDispatcher("erro.jsp");
            req.setAttribute("erro", e.getMessage());
            rq.forward(req, resp);
        }
    }

}
