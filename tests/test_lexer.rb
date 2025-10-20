require_relative '../lexer/lexer'
require_relative '../abstractions'

class LexerTest
  def initialize
    @test_count = 0
    @pass_count = 0
    @fail_count = 0
  end

  def run_all_tests
    puts "Running Lexer Tests..."
    puts "=" * 50

    test_literals
    test_arithmetic_operators
    test_relational_operators
    test_logical_operators
    test_bitwise_operators
    test_grouping_symbols
    test_identifiers_and_keywords
    test_strings
    test_complex_expressions
    test_edge_cases
    test_error_cases

    puts "\n" + "=" * 50
    puts "Lexer Test Results:"
    puts "Total tests: #{@test_count}"
    puts "Passed: #{@pass_count}"
    puts "Failed: #{@fail_count}"
    puts "Success rate: #{(@pass_count.to_f / @test_count * 100).round(2)}%"
  end

  private

  def assert_equal(expected, actual, test_name)
    @test_count += 1
    if expected == actual
      @pass_count += 1
      puts "✓ #{test_name}"
    else
      @fail_count += 1
      puts "✗ #{test_name}"
      puts "  Expected: #{expected.inspect}"
      puts "  Actual: #{actual.inspect}"
    end
  end

  def assert_token_type(tokens, index, expected_type, test_name)
    @test_count += 1
    if tokens[index] && tokens[index].type == expected_type
      @pass_count += 1
      puts "✓ #{test_name}"
    else
      @fail_count += 1
      puts "✗ #{test_name}"
      puts "  Expected type: #{expected_type}"
      puts "  Actual type: #{tokens[index]&.type}"
    end
  end

  def assert_token_value(tokens, index, expected_value, test_name)
    @test_count += 1
    if tokens[index] && tokens[index].src == expected_value
      @pass_count += 1
      puts "✓ #{test_name}"
    else
      @fail_count += 1
      puts "✗ #{test_name}"
      puts "  Expected value: #{expected_value}"
      puts "  Actual value: #{tokens[index]&.src}"
    end
  end

  def test_literals
    puts "\n--- Testing Literals ---"
    
    # Integer literals
    lexer = Lexer.new("123")
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :integer, "Integer literal type")
    assert_token_value(tokens, 0, "123", "Integer literal value")

    # Float literals
    lexer = Lexer.new("3.14")
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :float, "Float literal type")
    assert_token_value(tokens, 0, "3.14", "Float literal value")

    # Boolean literals
    lexer = Lexer.new("true")
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :bool, "Boolean true type")
    assert_token_value(tokens, 0, "true", "Boolean true value")

    lexer = Lexer.new("false")
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :bool, "Boolean false type")
    assert_token_value(tokens, 0, "false", "Boolean false value")

    # Null literal
    lexer = Lexer.new("null")
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :null, "Null literal type")
    assert_token_value(tokens, 0, "null", "Null literal value")
  end

  def test_arithmetic_operators
    puts "\n--- Testing Arithmetic Operators ---"
    
    lexer = Lexer.new("+ - * / % **")
    tokens = lexer.lexer
    
    assert_token_type(tokens, 0, :plus, "Plus operator")
    assert_token_type(tokens, 1, :minus, "Minus operator")
    assert_token_type(tokens, 2, :multiply, "Multiply operator")
    assert_token_type(tokens, 3, :divide, "Divide operator")
    assert_token_type(tokens, 4, :modulo, "Modulo operator")
    assert_token_type(tokens, 5, :exponent, "Exponent operator")
  end

  def test_relational_operators
    puts "\n--- Testing Relational Operators ---"
    
    lexer = Lexer.new("< <= > >= == !=")
    tokens = lexer.lexer
    
    assert_token_type(tokens, 0, :less_than, "Less than operator")
    assert_token_type(tokens, 1, :less_equal, "Less than or equal operator")
    assert_token_type(tokens, 2, :greater_than, "Greater than operator")
    assert_token_type(tokens, 3, :greater_equal, "Greater than or equal operator")
    assert_token_type(tokens, 4, :equal_equal, "Equal equal operator")
    assert_token_type(tokens, 5, :not_equal, "Not equal operator")
  end

  def test_logical_operators
    puts "\n--- Testing Logical Operators ---"
    
    lexer = Lexer.new("&& || !")
    tokens = lexer.lexer
    
    assert_token_type(tokens, 0, :logical_and, "Logical AND operator")
    assert_token_type(tokens, 1, :logical_or, "Logical OR operator")
    assert_token_type(tokens, 2, :logical_not, "Logical NOT operator")
  end

  def test_bitwise_operators
    puts "\n--- Testing Bitwise Operators ---"
    
    lexer = Lexer.new("& | ^ ~ << >>")
    tokens = lexer.lexer
    
    assert_token_type(tokens, 0, :bitwise_and, "Bitwise AND operator")
    assert_token_type(tokens, 1, :bitwise_or, "Bitwise OR operator")
    assert_token_type(tokens, 2, :bitwise_xor, "Bitwise XOR operator")
    assert_token_type(tokens, 3, :bitwise_not, "Bitwise NOT operator")
    assert_token_type(tokens, 4, :left_shift, "Left shift operator")
    assert_token_type(tokens, 5, :right_shift, "Right shift operator")
  end

  def test_grouping_symbols
    puts "\n--- Testing Grouping Symbols ---"
    
    lexer = Lexer.new("() {} ; ,")
    tokens = lexer.lexer
    
    assert_token_type(tokens, 0, :lparen, "Left parenthesis")
    assert_token_type(tokens, 1, :rparen, "Right parenthesis")
    assert_token_type(tokens, 2, :lbrace, "Left brace")
    assert_token_type(tokens, 3, :rbrace, "Right brace")
    assert_token_type(tokens, 4, :semicolon, "Semicolon")
    assert_token_type(tokens, 5, :comma, "Comma")
  end

  def test_identifiers_and_keywords
    puts "\n--- Testing Identifiers and Keywords ---"
    
    lexer = Lexer.new("print variable_name _underscore var123")
    tokens = lexer.lexer
    
    assert_token_type(tokens, 0, :print, "Print keyword")
    assert_token_type(tokens, 1, :identifier, "Identifier")
    assert_token_value(tokens, 1, "variable_name", "Identifier value")
    assert_token_type(tokens, 2, :identifier, "Underscore identifier")
    assert_token_value(tokens, 2, "_underscore", "Underscore identifier value")
    assert_token_type(tokens, 3, :identifier, "Numeric identifier")
    assert_token_value(tokens, 3, "var123", "Numeric identifier value")
  end

  def test_strings
    puts "\n--- Testing String Literals ---"
    
    lexer = Lexer.new('"hello world"')
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :string, "String literal type")
    assert_token_value(tokens, 0, "hello world", "String literal value")

    lexer = Lexer.new('"empty"')
    tokens = lexer.lexer
    assert_token_type(tokens, 0, :string, "Empty string type")
    assert_token_value(tokens, 0, "empty", "Empty string value")
  end

  def test_complex_expressions
    puts "\n--- Testing Complex Expressions ---"
    
    # Test arithmetic expression
    lexer = Lexer.new("2 + 3 * 4")
    tokens = lexer.lexer
    assert_equal(5, tokens.length, "Arithmetic expression token count")
    assert_token_type(tokens, 0, :integer, "First number")
    assert_token_type(tokens, 1, :plus, "Plus operator")
    assert_token_type(tokens, 2, :integer, "Second number")
    assert_token_type(tokens, 3, :multiply, "Multiply operator")
    assert_token_type(tokens, 4, :integer, "Third number")

    # Test logical expression
    lexer = Lexer.new("true && false || true")
    tokens = lexer.lexer
    assert_equal(5, tokens.length, "Logical expression token count")
    assert_token_type(tokens, 0, :bool, "First boolean")
    assert_token_type(tokens, 1, :logical_and, "Logical AND")
    assert_token_type(tokens, 2, :bool, "Second boolean")
    assert_token_type(tokens, 3, :logical_or, "Logical OR")
    assert_token_type(tokens, 4, :bool, "Third boolean")
  end

  def test_edge_cases
    puts "\n--- Testing Edge Cases ---"
    
    # Test whitespace handling
    lexer = Lexer.new("  123  \t 456  \n 789  ")
    tokens = lexer.lexer
    assert_equal(3, tokens.length, "Whitespace handling")
    assert_token_value(tokens, 0, "123", "First number after whitespace")
    assert_token_value(tokens, 1, "456", "Second number after whitespace")
    assert_token_value(tokens, 2, "789", "Third number after whitespace")

    # Test decimal numbers
    lexer = Lexer.new("0.5 1.0 3.14159")
    tokens = lexer.lexer
    assert_equal(3, tokens.length, "Decimal numbers count")
    assert_token_type(tokens, 0, :float, "First decimal")
    assert_token_type(tokens, 1, :float, "Second decimal")
    assert_token_type(tokens, 2, :float, "Third decimal")

    # Test assignment operator
    lexer = Lexer.new("x = 5")
    tokens = lexer.lexer
    assert_equal(3, tokens.length, "Assignment expression count")
    assert_token_type(tokens, 0, :identifier, "Variable name")
    assert_token_type(tokens, 1, :assign, "Assignment operator")
    assert_token_type(tokens, 2, :integer, "Assigned value")
  end

  def test_error_cases
    puts "\n--- Testing Error Cases ---"
    
    # Test unknown characters
    lexer = Lexer.new("@#$")
    tokens = lexer.lexer
    assert_equal(3, tokens.length, "Unknown characters count")
    assert_token_type(tokens, 0, :unknown, "First unknown character")
    assert_token_type(tokens, 1, :unknown, "Second unknown character")
    assert_token_type(tokens, 2, :unknown, "Third unknown character")

    # Test incomplete string
    lexer = Lexer.new('"incomplete string')
    tokens = lexer.lexer
    assert_equal(1, tokens.length, "Incomplete string count")
    assert_token_type(tokens, 0, :string, "Incomplete string type")
  end
end

# Run the tests
if __FILE__ == $0
  LexerTest.new.run_all_tests
end
