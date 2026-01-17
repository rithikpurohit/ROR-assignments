module LoggerModule
  def log(message)
    puts "[LOG] #{message}"
  end
end

class Employee
  include LoggerModule

  attr_reader :name, :employee_id, :base_salary

  def initialize(name, employee_id, base_salary)
    @name = name
    @employee_id = employee_id
    @base_salary = base_salary
    log("Employee created: #{name}")
  end

  def display_details
    puts "Name: #{@name}"
    puts "ID: #{@employee_id}"
    puts "Role: #{self.class}"
  end

  def calculate_salary
    @base_salary
  end
end

class Developer < Employee
  def initialize(name, employee_id, base_salary, bonus)
    super(name, employee_id, base_salary)
    @bonus = bonus
  end

  def calculate_salary
    @base_salary + @bonus
  end
end

class Manager < Employee
  def initialize(name, employee_id, base_salary, incentive)
    super(name, employee_id, base_salary)
    @incentive = incentive
  end

  def calculate_salary
    @base_salary + @incentive
  end
end

employees = []

employees << Developer.new("Rahul", 101, 50000, 5000)
employees << Manager.new("Anita", 102, 70000, 5000)

employees.each do |employee|
  employee.display_details
  puts "Salary: #{employee.calculate_salary}"
  puts "-" * 30
end