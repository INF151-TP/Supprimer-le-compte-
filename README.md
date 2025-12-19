# fac_project
projet de TD
class Compte{
private double solde;
public Compte(double soldeinitial)
{
solde=soldeinitial;
}
public void retirer(double montant)
{
if(montant<=solde)
{
solde-=montant;
System.out.println("Retrait reussi.Nouneau solde:"+solde);
}
else{
System.out.println("solde insuffisant!);
}
}
}
public class main{
public static void main(String[] args)
{
Compte c=new Compte(10000);
c.retirer(3000);
}
}
