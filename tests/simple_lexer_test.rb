require_relative '../parser'
require_relative '../lexer/lexer'
require_relative '../abstractions'

# Simple command-line parser tester
puts "=== Parser Tests ==="
puts

# Programs to test based on your video instructions
test_cases = {
  # Arithmetic programs
  "1" => { name: "Arithmetic: print 5 + 2", input: "print 5 + 2;" },
  "2" => { name: "Arithmetic: print 10 * 6 - 10 % 4", input: "print 10 * 6 - 10 % 4;" },
  "3" => { name: "Arithmetic: print (5 + 2) * 3 % 4", input: "print (5 + 2) * 3 % 4;" },
  "4" => { name: "Arithmetic: print ~6", input: "print ~6;" },
  "5" => { name: "Arithmetic: print 2 ** 9", input: "print 2 ** 9;" },
  "6" => { name: "Arithmetic: print 45 & ---(1 + 3)", input: "print 45 & ---(1 + 3);" },
  "7" => { name: "Arithmetic: 9 << 1", input: "9 << 1;" },

  # Logic programs
  "8" => { name: "Logic: print 8 >= 7 + 1", input: "print 8 >= 7 + 1;" },
  "9" => { name: "Logic: print !!!!false", input: "print !!!!false;" },
  "10" => { name: "Logic: print true || !false", input: "print true || !false;" },
  "11" => { name: "Logic: print (5 > 3) && !(2 > 8)", input: "print (5 > 3) && !(2 > 8);" },

  # Variables programs
  "12" => { name: "Variables: x = 5", input: "x = 5;" },
  "13" => { name: "Variables: print x + x * x", input: "print x + x * x;" },
  "14" => { name: "Variables: x = 999", input: "x = 999;" },
  "15" => { name: "Variables: print x", input: "print x;" },

  # Optional malformed code examples
  "16" => { name: "Malformed: missing semicolon", input: "print 5 + 2" },
  "17" => { name: "Malformed: unexpected token", input: "print +" }
}

# Recursive AST printer
def print_ast(node, indent = 0)
  prefix = "  " * indent

  case node
  when Primitive::Int, Primitive::Float, Primitive::Bool, Primitive::String, Misc::Var_reference
    puts "#{prefix}#{node.class}: #{node.inspect}"
  when Misc::Print
    puts "#{prefix}Print:"
    print_ast(node.expr, indent + 1)
  when Misc::Assign_state
    puts "#{prefix}Assign:"
    print_ast(node.variable, indent + 1)
    print_ast(node.expr, indent + 1)
  when Misc::Block
    puts "#{prefix}Block:"
    stmts = node.instance_variable_get(:@stmts) || []
    stmts.each { |stmt| print_ast(stmt, indent + 1) }
  else
    if node.respond_to?(:left_node) && node.respond_to?(:right_node)
      puts "#{prefix}#{node.class} (#{node.start_idx}-#{node.end_idx}):"
      print_ast(node.left_node, indent + 1)
      print_ast(node.right_node, indent + 1)
    elsif node.respond_to?(:node)
      puts "#{prefix}#{node.class} (#{node.start_idx}-#{node.end_idx}):"
      print_ast(node.node, indent + 1)
    else
      puts "#{prefix}#{node.class}: #{node.inspect}"
    end
  end
end

def run_parser_test(input, test_name)
  puts "--- #{test_name} ---"
  puts "Input: #{input.inspect}"
  
  begin
    lexer = Lexer.new(input)
    tokens = lexer.lexer
    puts "Tokens: #{tokens.map { |t| "#{t.type}('#{t.src}')" }.join(' ')}"
    
    parser = Parser.new(tokens)
    
    if input.include?(';') || input.strip.start_with?('{')
      result = parser.parse_program
      puts "Parsed as: Program"
    else
      result = parser.parse_expr
      puts "Parsed as: Expression"
    end
    
    puts "Result class: #{result.class}"
    puts "AST:"
    print_ast(result)
    
  rescue => e
    puts "Error: #{e.message}"
  end
  puts
end

# Handle command line arguments
if ARGV.empty?
  puts "Usage: ruby simple_parser_test.rb [test_number|all|custom \"input\"]"
  puts "Available tests:"
  test_cases.each do |num, test|
    puts "  #{num}: #{test[:name]}"
  end
  puts "  all: Run all tests"
  puts "  custom \"input\": Test custom input"
elsif ARGV[0] == "all"
  puts "Running all parser tests:"
  puts "=" * 50
  test_cases.each do |num, test|
    run_parser_test(test[:input], "#{num}. #{test[:name]}")
  end
elsif ARGV[0] == "custom" && ARGV[1]
  run_parser_test(ARGV[1], "Custom Test")
elsif test_cases[ARGV[0]]
  num = ARGV[0]
  test = test_cases[num]
  run_parser_test(test[:input], "#{num}. #{test[:name]}")
else
  puts "Invalid test number. Use 1-17, 'all', or 'custom \"input\"'"
end
