require_relative '../lexer/lexer'
require_relative '../abstractions'

# Simple command-line lexer tester
puts "=== Lexer Test Suite ==="
puts

# Predefined test cases
test_cases = {
  "1" => {
    name: "Basic literals: 123 3.14 true false null",
    input: "123 3.14 true false null"
  },
  "2" => {
    name: "Arithmetic operators: + - * / % **",
    input: "+ - * / % **"
  },
  "3" => {
    name: "Relational operators: < <= > >= == !=",
    input: "< <= > >= == !="
  },
  "4" => {
    name: "Logical operators: && || !",
    input: "&& || !"
  },
  "5" => {
    name: "Bitwise operators: & | ^ ~ << >>",
    input: "& | ^ ~ << >>"
  },
  "6" => {
    name: "Grouping symbols: () {} ; ,",
    input: "() {} ; ,"
  },
  "7" => {
    name: "Identifiers and keywords: print variable_name _underscore var123",
    input: "print variable_name _underscore var123"
  },
  "8" => {
    name: "String literals: \"hello world\" \"empty\"",
    input: '"hello world" "empty"'
  },
  "9" => {
    name: "Complex expression: 2 + 3 * 4",
    input: "2 + 3 * 4"
  },
  "10" => {
    name: "Assignment: x = 5",
    input: "x = 5"
  },
  "11" => {
    name: "Whitespace handling:   123  \t 456  \n 789  ",
    input: "  123  \t 456  \n 789  "
  },
  "12" => {
    name: "Decimal numbers: 0.5 1.0 3.14159",
    input: "0.5 1.0 3.14159"
  },
  "13" => {
    name: "Unknown characters test",
    input: "unknown"
  },
  "14" => {
    name: "Incomplete string test",
    input: "incomplete"
  },
  "15" => {
    name: "Mixed expression: true && false || true",
    input: "true && false || true"
  }
}

def run_lexer_test(input, test_name)
  puts "--- #{test_name} ---"
  puts "Input: #{input.inspect}"
  
  lexer = Lexer.new(input)
  tokens = lexer.lexer
  
  puts "Tokens generated: #{tokens.length}"
  tokens.each_with_index do |token, i|
    puts "  #{i}: type=#{token.type}, src='#{token.src}'"
  end
  puts
end

# Handle command line arguments
if ARGV.empty?
  puts "Usage: ruby test_lexer.rb [test_number|all|custom \"input\"]"
  puts "Available tests:"
  test_cases.each do |num, test|
    puts "  #{num}: #{test[:name]}"
  end
  puts "  all: Run all tests"
  puts "  custom \"input\": Test custom input"
elsif ARGV[0] == "all"
  puts "Running all lexer tests:"
  puts "=" * 50
  test_cases.each do |num, test|
    run_lexer_test(test[:input], "#{num}. #{test[:name]}")
  end
elsif ARGV[0] == "custom" && ARGV[1]
  run_lexer_test(ARGV[1], "Custom Test")
elsif test_cases[ARGV[0]]
  num = ARGV[0]
  test = test_cases[num]
  run_lexer_test(test[:input], "#{num}. #{test[:name]}")
else
  puts "Invalid test number. Use 1-15, 'all', or 'custom \"input\"'"
end
