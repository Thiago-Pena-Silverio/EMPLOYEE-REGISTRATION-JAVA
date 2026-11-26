
package modelo;


public class Funcionario {
    private String nome;
    private String cargo;
    private float sal;

    public Funcionario(String nome, String cargo, float sal) {
        this.nome = nome;
        this.cargo = cargo;
        this.sal = sal;
    }

    public Funcionario() {
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getCargo() {
        return cargo;
    }

    public void setCargo(String cargo) {
        this.cargo = cargo;
    }

    public float getSal() {
        return sal;
    }

    public void setSal(float sal) {
        if(sal>1000 && sal<=10000)
           this.sal = sal;
        else
            throw new IllegalArgumentException("Salário inválido");
    }
    
    
}
