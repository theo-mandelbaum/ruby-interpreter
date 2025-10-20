require_relative ../'abstractions'
require_relative '../evaluator'

# Simple command-line evaluator
runtime = Misc::Runtime.new
evaluator = Evaluator.new(runtime)

# Set up some variables for testing
runtime.set_var("a", Primitive::Int.new(5))
runtime.set_var("b", Primitive::Int.new(7))
runtime.set_var("i", Primitive::Int.new(4))
runtime.set_var("j", Primitive::Int.new(10))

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
  },
  "10" => {
    name: "Fail typecheck: 7.5 << 2",
    code: -> {
      Bitwise::Left_shift.new(
        Primitive::Float.new(7.5),
        Primitive::Int.new(2)
      ).visit(evaluator)
    }
  },
  "11" => {
    name: "Fail typecheck: true >= 10",
    code: -> {
      Relational::Greater_than_or_equal.new(
        Primitive::Bool.new("true"),
        Primitive::Int.new(10)
      ).visit(evaluator)
    }
  },
  "12" => {
    name: "Fail typecheck: 'fooo' / 3",
    code: -> {
      Operation::Divide.new(
        Primitive::String.new("fooo"),
        Primitive::Int.new(3)
      ).visit(evaluator)
    }
  },
  "13" => {
    name: "Multi state programs: x = 17, print x",
    code: -> {
      assign_x = Misc::Assign_state.new(
        Primitive::String.new("x"),
        Primitive::Int.new(17)
      )
      print_x = Misc::Print.new(
        Misc::Var_reference.new(Primitive::String.new("x"))
      )
      program = Misc::Block.new([assign_x, print_x])
      program.visit(evaluator)
    }
  },
  "14" => {
    name: "Multi state programs: count = 6 << 1, delta = 3,
          count = count + delta, print count",
    code: -> {
      assign_count = Misc::Assign_state.new(
        Primitive::String.new("count"),
        Bitwise::Left_shift.new(Primitive::Int.new(6), Primitive::Int.new(1))
      )
      assign_delta = Misc::Assign_state.new(
        Primitive::String.new("delta"),
        Primitive::Int.new(3)
      )
      assign_count_again = Misc::Assign_state.new(
        Primitive::String.new("count"),
        Operation::Add.new(
          Misc::Var_reference.new(Primitive::String.new("count")),
          Misc::Var_reference.new(Primitive::String.new("delta"))
        )
      )
      print_count = Misc::Print.new(
        Misc::Var_reference.new(Primitive::String.new("count"))
      )
      program = Misc::Block.new([assign_count, assign_delta, assign_count_again, print_count])
      program.visit(evaluator)
    }
  },
  "15" => {
    name: "Multi state programs: n = 18, print n <= 18,
          print 13 <= n && n <= 16, print -(n ** 2)",
    code: -> {
      assign_n = Misc::Assign_state.new(
        Primitive::String.new("n"),
        Primitive::Int.new(18)
      )
      print_first = Misc::Print.new(
        Relational::Less_than_or_equal.new(
          Misc::Var_reference.new(Primitive::String.new("n")),
          Primitive::Int.new(18)
        )
      )
      print_second = Misc::Print.new(
        Logical::And.new(
          Relational::Less_than_or_equal.new(
            Primitive::Int.new(13),
            Misc::Var_reference.new(Primitive::String.new("n"))
          ),
          Relational::Less_than_or_equal.new(
            Misc::Var_reference.new(Primitive::String.new("n")),
            Primitive::Int.new(16)
          )
        )
      )
      print_third = Misc::Print.new(
        Operation::Negation.new(
          Operation::Exponent.new(
            Misc::Var_reference.new(Primitive::String.new("n")),
            Primitive::Int.new(2)
          )
        )
      )
      program = Misc::Block.new([assign_n, print_first, print_second, print_third])
      program.visit(evaluator)
    }
  },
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
