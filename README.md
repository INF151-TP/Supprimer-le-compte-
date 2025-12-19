
package TpINF151.TPINFO151;

public class Main {
    public static void main(String[] args) {
        
        AccountService accountService = new AccountService();

        accountService.addAccount(new Account("A1", "USER123", 50000));
        accountService.addAccount(new Account( "A1", "USER123", 10000));

        TransferService transferService = new TransferService(accountService);
        TransferController controller = new TransferController(transferService);
    
        controller.handleTransfer("USER123", "A1", "A2", 15000);
        
    }
}
package TpINF151.TPINFO151;

public class Account {
    private String accountId;
    private String ownerId ;
    private double balance ;

    public Account(String accountId, String ownerId, double balance) {
        this.accountId = accountId ;
        this.ownerId = ownerId ;
        this.balance = balance ;
    }

    public String getAccountId() {
        return accountId ;
    }

    public String getOwnerId() {
        return ownerId ;
    }

    public double getbalance() {
        return balance ;
    }

    public void debit(double amount) {
        this.balance -= amount;
    }

    public void credit(double amount) {
        this.balance += amount ;
    }
}
package TpINF151.TPINFO151;

import java.util.HashMap;
public class AccountService {

    private HashMap<String, Account> accounts = new HashMap<>() ;

    public void addAccount(Account a) {
        accounts.put(a.getAccountId(), a);
    }

    public Account getAccount(String accountId) {
        return accounts.get(accountId);

    }
}
package TpINF151.TPINFO151;

import java.util.Date ;
public class Transaction {
    private String transactionId ;
    private String fromAccount ;
    private String toAccount ;
    private Date date ;
    private double amount ;
    
    public Transaction(String transactionId, String fromAccount, String toAccount, double amount) {
        this.transactionId = transactionId ;
        this.fromAccount = fromAccount ;
        this.toAccount = toAccount ;
        this.date = new Date() ;
    }
    @Override

    public String toString() {
        return "Transaction : " + transactionId +
        " | De : " + fromAccount +
        " | Vers : " + toAccount +
        " | Montant : " + amount +
        " | Date : " + date ;
    }
}
package TpINF151.TPINFO151;

public class TransferController {

    private TransferService transferService;

    public TransferController(TransferService transferService) {
        this.transferService = transferService;
    }

    public void handleTransfer(String userId, String fromAccountId, String toAccountId, double amount) {
        try {
            Transaction tx = transferService.transfer(userId, fromAccountId, toAccountId, amount);
            System.out.println("Transfert reussi !");
            System.out.println(tx);

        }catch(Exception e) {
            System.out.println("Erreur : " + e.getMessage());
        
        }
    }
}
package TpINF151.TPINFO151;

import java.util.UUID;

public class TransferService {

    private AccountService accountService;

    public TransferService(AccountService accountService) {
        this.accountService = accountService;
    }

    public Transaction transfer(String userId, String fromAccountId, String toAccountId, double amount) throws Exception {
        Account from = accountService.getAccount(fromAccountId);
        Account to = accountService.getAccount(toAccountId);
    

    if (from == null) {
        throw new Exception("Le compte source n'existe pas");
    }
    if (to == null) {
        throw new Exception("Le compte bénéficiaire n'existe pas");
    }

    if (!from.getOwnerId().equals(userId)) {
        throw new Exception("Ce compte ne vous appartient pas.");
    }

    if(from.getbalance() < amount) {
        throw new Exception("Solde insuffisant pour effectuer le transfert.");
    }

    from.debit(amount);
    to.credit(amount);

    String id = UUID.randomUUID().toString();

    Transaction tx = new Transaction(id, fromAccountId, toAccountId, amount);
        return tx;
        }
    }



    

    return tx;

    }
}



