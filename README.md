import java.util.Scanner;

public class MenuPrincipal {

    public static void afficherMenu() {
        System.out.println("===== GESTION DE BANQUE =====");
        System.out.println("1. Créer un compte");
        System.out.println("2. Dépôt");
        System.out.println("3. Retrait");
        System.out.println("4. Consultation du solde");
        System.out.println("5. Transfert");
        System.out.println("6. Quitter");
        System.out.print("Votre choix : ");
    }

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int choix;

        do {
            afficherMenu();
            choix = scanner.nextInt();

            switch (choix) {
                case 1:
                    System.out.println("Création de compte...");
                    break;
                case 2:
                    System.out.println("Dépôt...");
                    break;
                case 3:
                    System.out.println("Retrait...");
                    break;
                case 4:
                    System.out.println("Consultation du solde...");
                    break;
                case 5:
                    System.out.println("Transfert...");
                    break;
                case 6:
                    System.out.println("Au revoir !");
                    break;
                default:
                    System.out.println("Choix invalide !");
            }

            System.out.println();

        } while (choix != 6);

        scanner.close();
    }
}
