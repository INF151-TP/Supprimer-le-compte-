import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

// Exception : solde insuffisant
class SoldeInsuffisantException extends Exception {
    public SoldeInsuffisantException(String m){ super(m); }
}

// Exception : montant invalide (dépôt, retrait, solde initial)
class MontantInvalideException extends Exception {
    public MontantInvalideException(String m){ super(m); }
}

// Classe représentant un compte bancaire
class Compte {
    private double solde;

    // Constructeur avec gestion du solde initial
    public Compte(double s) throws MontantInvalideException {
        if(s<0) throw new MontantInvalideException("Solde initial negatif"); // Erreur si solde < 0
        solde=s;
    }

    // Déposer de l’argent avec vérification du montant
    public void deposer(double m) throws MontantInvalideException {
        if(m<=0) throw new MontantInvalideException("Montant invalide"); // Erreur si montant ≤ 0
        solde+=m;
    }

    // Retirer de l’argent avec vérification du montant et du solde
    public void retirer(double m) throws MontantInvalideException, SoldeInsuffisantException {
        if(m<=0) throw new MontantInvalideException("Montant invalide"); // Erreur si montant ≤ 0
        if(m>solde) throw new SoldeInsuffisantException("Solde insuffisant"); // Erreur si solde insuffisant
        solde-=m;
    }
}

// Classe principale gérant la banque
public class Banque {
    private Map<String,Compte> comptes=new HashMap<>(); // Stockage des comptes
    private Scanner sc=new Scanner(System.in);

    // Méthode pour lire un double de manière sécurisée
    private double lireDouble(){
        while(true){
            try{return sc.nextDouble();} // Lecture du nombre
            catch(Exception e){ sc.next(); System.out.print("Nombre invalide : "); } // Erreur entrée non numérique
        }
    }

    // Créer un compte avec gestion des erreurs
    private void creerCompte(){
        System.out.print("Numero compte : "); String num=sc.next(); // Lecture numéro compte
        System.out.print("Solde initial : "); double s=lireDouble(); // Lecture solde initial
        try{
            comptes.put(num,new Compte(s)); // Tentative de création du compte
            System.out.println("Compte cree");
        } catch(Exception e){ System.out.println("Erreur : "+e.getMessage()); } // Affichage de l’erreur
    }

    // Déposer de l’argent avec gestion des erreurs
    private void deposer(){
        System.out.print("Numero compte : "); String num=sc.next();
        if(!comptes.containsKey(num)){ System.out.println("Compte invalide"); return; } // Vérification compte
        System.out.print("Montant : "); double m=lireDouble();
        try{ comptes.get(num).deposer(m); System.out.println("Depot OK"); } // Dépôt réussi
        catch(Exception e){ System.out.println("Erreur : "+e.getMessage()); } // Gestion des erreurs
    }

    // Retirer de l’argent avec gestion des erreurs
    private void retirer(){
        System.out.print("Numéro compte : "); String num=sc.next();
        if(!comptes.containsKey(num)){ System.out.println("Compte invalide"); return; } // Vérification compte
        System.out.print("Montant : "); double m=lireDouble();
        try{ comptes.get(num).retirer(m); System.out.println("Retrait OK"); } // Retrait réussi
        catch(Exception e){ System.out.println("Erreur : "+e.getMessage()); } // Gestion des erreurs
    }

    // Boucle principale du menu
    public void run(){
        while(true){
            System.out.println("\n1-Créer 2-Dépôt 3-Retrait 4-Quitter\nChoix : ");
            int c;
            try{ c=sc.nextInt(); } catch(Exception e){ sc.next(); c=0; } // Gestion erreur entrée non numérique
            switch(c){
                case 1: creerCompte(); break;
                case 2: deposer(); break;
                case 3: retirer(); break;
                case 4: System.out.println("Bye !"); return; // Quitter
                default: System.out.println("Option invalide"); // Option non valide
            }
        }
    }

    // Point d’entrée
    public static void main(String[] args) {
       new Banque().run();
      }
}
