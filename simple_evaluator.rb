require_relative 'abstractions'
require_relative 'evaluator'

# Simple command-line evaluator
evaluator = Evaluator.new

# Set up some variables for testing
evaluator.instance_variable_get(:@symbol_table)["a"] = Primitive::Int.new(5)
evaluator.instance_variable_get(:@symbol_table)["b"] = Primitive::Int.new(7)
evaluator.instance_variable_get(:@symbol_table)["i"] = Primitive::Int.new(4)
evaluator.instance_variable_get(:@symbol_table)["j"] = Primitive::Int.new(10)

# Predefined expressions
expressions = {
  "1" => {
    name: "Arithmetic: (7 * 4 + 3) % 12",
    code: -> {
      Operation::Modulo.new(
        Operation::Add.new(
          Operation::Multiply.new(Primitive::Int.new(7), Primitive::Int.new(4)),
          Primitive::Int.new(3)
        ),
        Primitive::Int.new(12)
      ).visit(evaluator)
    }
  },
  "2" => {
    name: "Negation and rvalues: a * b",
    code: -> {
      Operation::Multiply.new(
        Misc::Var_reference.new(Primitive::String.new("a")),
        Misc::Var_reference.new(Primitive::String.new("b"))
      ).visit(evaluator)
    }
  },
  "3" => {
    name: "Rvalue lookup and shift: i << 3",
    code: -> {
      Bitwise::Left_shift.new(
        Misc::Var_reference.new(Primitive::String.new("i")),
        Primitive::Int.new(3)
      ).visit(evaluator)
    }
  },
  "4" => {
    name: "Rvalue lookup and comparison: j == j + 0",
    code: -> {
      Relational::Equals.new(
        Misc::Var_reference.new(Primitive::String.new("j")),
        Operation::Add.new(
          Misc::Var_reference.new(Primitive::String.new("j")),
          Primitive::Int.new(0)
        )
      ).visit(evaluator)
    }
  },
  "5" => {
    name: "Logic and comparison: !(3.3 > 3.2)",
    code: -> {
      Logical::Not.new(
        Relational::Greater_than.new(
          Primitive::Float.new(3.3),
          Primitive::Float.new(3.2)
        )
      ).visit(evaluator)
    }
  },
  "6" => {
    name: "Double negation: --(6 * 8)",
    code: -> {
      Operation::Negation.new(
        Operation::Negation.new(
          Operation::Multiply.new(Primitive::Int.new(6), Primitive::Int.new(8))
        )
      ).visit(evaluator)
    }
  },
  "7" => {
    name: "Bitwise operations: ~5 | ~8",
    code: -> {
      Bitwise::Or.new(
        Bitwise::Not.new(Primitive::Int.new(5)),
        Bitwise::Not.new(Primitive::Int.new(8))
      ).visit(evaluator)
    }
  },
  "8" => {
    name: "Casting: float(7) / 2",
    code: -> {
      Operation::Divide.new(
        Casting::Int_to_float.new(Primitive::Int.new(7)),
        Primitive::Int.new(2)
      ).visit(evaluator)
    }
  },
  "9" => {
    name: "Assignment: n = 9 & 3",
    code: -> {
      Misc::Assign_state.new(
        Primitive::String.new("n"),
        Bitwise::And.new(Primitive::Int.new(9), Primitive::Int.new(3))
      ).visit(evaluator)
    }
  }
}

# Handle command line arguments
if ARGV.empty?
  puts "Usage: ruby simple_evaluator.rb [expression_number|all]"
  puts "Available expressions:"
  expressions.each do |num, expr|
    puts "  #{num}: #{expr[:name]}"
  end
  puts "  all: Run all expressions"
elsif ARGV[0] == "all"
  puts "Running all expressions:"
  puts "=" * 50
  expressions.each do |num, expr|
    puts "#{num}. #{expr[:name]}"
    result = expr[:code].call
    puts "   Result: #{result.value}"
    puts
  end
else
  num = ARGV[0]
  if expressions[num]
    puts expressions[num][:name]
    result = expressions[num][:code].call
    puts "Result: #{result.value}"
  else
    puts "Invalid expression number. Use 1-9 or 'all'"
  end
end
