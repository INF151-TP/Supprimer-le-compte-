import java.util.ArrayList;
import java.time.LocalDate;
import java.util.Scanner;
public class trans{
    private String numerocompte;
    private double solde;
    private ArrayList<Transaction>historique;
    //constructeur
    public trans(String numerocompte)
    {
        this.numerocompte=numerocompte;
        this.solde=0;
        this.historique=new ArrayList<>();
    }
    private static class Transaction{
        private LocalDate date;
        private String type;
        private double montant;
        private double soldeapres;
    
    private Transaction(LocalDate date,String type,double montant,double soldeapres)
    {
        this.date=date;
        this.type=type;
        this.montant=montant;
        this.soldeapres=soldeapres;
    }
}
public void ajouterTransaction(LocalDate date,String type,double montant)

{
    if(type.toLowerCase().startsWith("retrait")||type.toLowerCase().startsWith("virement"))
    {
        if(montant<=solde)
        {
            solde-=montant;
        }
        else{
            System.out.println("Transaction echoue :solde insuffisanr pour"+type);
            return;
        }
        
    }
    else{
          solde+=montant;  
        }
        historique.add(new Transaction(date,type,montant,solde));
}

public void afficherHistorique()
{

    System.out.println("\n==HISTORIQUE DU COMPTE"+numerocompte+"===");
    for(Transaction t:historique)
    {
        System.out.println(t.date+"|"+t.type+"| montant : "+t.montant+"|solde :"+t.soldeapres);
    }
}
public void afficherHistoriquepardate(LocalDate daterecherche)
{
    System.out.println("\n===HISTORIQUE DU"+ daterecherche+"===");
    boolean trouve=false;
    for(Transaction t:historique)
    {
        if(t.date.equals(daterecherche))
        {
            System.out.println(t.date+"|"+t.type+"|montant :"+t.montant+"|solde :"+t.soldeapres);
            trouve=true;
        }
    }
    if(!trouve)
    {
        System.out.println("aucune transaction a cette date.");
    }
}

   
public static void main(String[] args)
{
    trans compte=new trans("AC102");
        compte.ajouterTransaction(LocalDate.of(2025,11,13), "depot", 2000);
    compte.ajouterTransaction(LocalDate.of(2025,11,14), "retrait", 200);
    compte.ajouterTransaction(LocalDate.of(2025,11,14),"virement vers alice",150);
    compte.afficherHistorique();
    Scanner sc=new Scanner(System.in);
    System.out.print("\n entrez la date a consulter(aaaa/mm/jj) :");
    String input=sc.nextLine();
    LocalDate daterecherche=LocalDate.parse(input);
    compte.afficherHistoriquepardate(daterecherche);
    sc.close();
}
}
    
