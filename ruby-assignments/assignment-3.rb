class BankAccount
  def initialize(account_holder, balance)
    @account_holder = account_holder
    @balance = balance
  end

  def deposit(amount)
    @balance += amount
    puts "Deposited #{amount}"
  end

  def withdraw(amount)
    if amount > @balance
      puts "Insufficient balance"
    else
      @balance -= amount
      puts "Withdrawn #{amount}"
    end
  end

  def show_balance
    puts "Current balance: #{@balance}"
  end
end

account = BankAccount.new("Rithik", 0)
account.deposit(15000)
account.withdraw(8000)
account.show_balance


puts "Account Holder: #{account.instance_variable_get(:@account_holder)}"
