require_relative '../parser'
require_relative '../lexer/lexer'
require_relative '../abstractions'

# Simple command-line parser tester
puts "=== Parser Test Suite ==="
puts

# Predefined test cases
test_cases = {
  "1" => {
    name: "Integer literal: 123",
    input: "123"
  },
  "2" => {
    name: "Float literal: 3.14",
    input: "3.14"
  },
  "3" => {
    name: "Boolean literals: true false",
    input: "true"
  },
  "4" => {
    name: "String literal: \"hello\"",
    input: '"hello"'
  },
  "5" => {
    name: "Null literal: null",
    input: "null"
  },
  "6" => {
    name: "Identifier: variable",
    input: "variable"
  },
  "7" => {
    name: "Addition: 2 + 3",
    input: "2 + 3"
  },
  "8" => {
    name: "Subtraction: 5 - 2",
    input: "5 - 2"
  },
  "9" => {
    name: "Multiplication: 3 * 4",
    input: "3 * 4"
  },
  "10" => {
    name: "Division: 8 / 2",
    input: "8 / 2"
  },
  "11" => {
    name: "Modulo: 7 % 3",
    input: "7 % 3"
  },
  "12" => {
    name: "Exponentiation: 2 ** 3",
    input: "2 ** 3"
  },
  "13" => {
    name: "Logical AND: true && false",
    input: "true && false"
  },
  "14" => {
    name: "Logical OR: true || false",
    input: "true || false"
  },
  "15" => {
    name: "Logical NOT: !true",
    input: "!true"
  },
  "16" => {
    name: "Equality: 5 == 5",
    input: "5 == 5"
  },
  "17" => {
    name: "Inequality: 5 != 3",
    input: "5 != 3"
  },
  "18" => {
    name: "Less than: 3 < 5",
    input: "3 < 5"
  },
  "19" => {
    name: "Greater than: 5 > 3",
    input: "5 > 3"
  },
  "20" => {
    name: "Bitwise AND: 5 & 3",
    input: "5 & 3"
  },
  "21" => {
    name: "Bitwise OR: 5 | 3",
    input: "5 | 3"
  },
  "22" => {
    name: "Bitwise XOR: 5 ^ 3",
    input: "5 ^ 3"
  },
  "23" => {
    name: "Bitwise NOT: ~5",
    input: "~5"
  },
  "24" => {
    name: "Left shift: 5 << 2",
    input: "5 << 2"
  },
  "25" => {
    name: "Right shift: 5 >> 2",
    input: "5 >> 2"
  },
  "26" => {
    name: "Negation: -5",
    input: "-5"
  },
  "27" => {
    name: "Double negation: --5",
    input: "--5"
  },
  "28" => {
    name: "Grouping: (2 + 3)",
    input: "(2 + 3)"
  },
  "29" => {
    name: "Nested grouping: ((2 + 3) * 4)",
    input: "((2 + 3) * 4)"
  },
  "30" => {
    name: "Assignment: x = 5;",
    input: "x = 5;"
  },
  "31" => {
    name: "Print statement: print 42;",
    input: "print 42;"
  },
  "32" => {
    name: "Block: { x = 5; print x; }",
    input: "{ x = 5; print x; }"
  },
  "33" => {
    name: "Complex expression: 2 + 3 > 4 && true",
    input: "2 + 3 > 4 && true"
  },
  "34" => {
    name: "Precedence test: 2 + 3 * 4",
    input: "2 + 3 * 4"
  },
  "35" => {
    name: "Logical precedence: true || false && true",
    input: "true || false && true"
  }
}

def run_parser_test(input, test_name)
  puts "--- #{test_name} ---"
  puts "Input: #{input.inspect}"
  
  begin
    lexer = Lexer.new(input)
    tokens = lexer.lexer
    puts "Tokens: #{tokens.map { |t| "#{t.type}('#{t.src}')" }.join(' ')}"
    
    parser = Parser.new(tokens)
    
    # Try to parse as expression first
    if input.include?(';') || input.strip.start_with?('{')
      result = parser.parse_program
      puts "Parsed as: Program"
    else
      result = parser.parse_expr
      puts "Parsed as: Expression"
    end
    
    puts "Result class: #{result.class}"
    puts "Result: #{result.inspect}"
    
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
  puts "Invalid test number. Use 1-35, 'all', or 'custom \"input\"'"
end
