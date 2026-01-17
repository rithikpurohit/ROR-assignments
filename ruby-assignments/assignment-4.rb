class BankAccount
  def initialize(name, balance)
    @name = name
    @balance = balance
  end

  def show_balance
    puts "#{@name} balance is #{@balance}"
  end
end


