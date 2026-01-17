# 1. Why do we use inheritance?
# Inheritance allows a class to reuse properties, methods of its parent class, reducing code duplication and improving maintainability and modularity of code.

# 2. Why can’t we create objects from modules?
# Modules are like interfaces which contains methods and constants. They cannot have an instance of their own, but we can use them to share thier functionality across classes.

# 3. Difference between include and extend?
# include adds module methods as instance methods extend adds module methods as class methods. Meaning included methods can be called on instance of the class, while extended methods can be called on every instance of that class.

# 4. When should we use a module instead of a class?
# We use modules when we want to share common functions across multiple unrelated classes or provide utility/helper methods.