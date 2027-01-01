

class BankAccount{
    int accountID;
    double balance;

    void withdraw(double amount){
        if(amount <= balance){
            balance = balance - amount;
        }
        else{
            print("the balance is not sufficient");
        }
    }
    void deposit(double amount){
        if(amount > 0){
            balance = balance + amount;
        }
    }

    BankAccount(this.accountID , this.balance);
    BankAccount.empty(this.accountID) : balance = 0;
}