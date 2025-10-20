require_relative '../parser'
require_relative '../lexer/lexer'
require_relative '../abstractions'

class ParserTest
  def initialize
    @test_count = 0
    @pass_count = 0
    @fail_count = 0
  end

  def run_all_tests
    puts "Running Parser Tests..."
    puts "=" * 50

    test_literals
    test_arithmetic_expressions
    test_logical_expressions
    test_relational_expressions
    test_bitwise_expressions
    test_unary_operators
    test_grouping
    test_assignment
    test_print_statements
    test_blocks
    test_complex_expressions
    test_precedence
    test_error_cases

    puts "\n" + "=" * 50
    puts "Parser Test Results:"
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

  def assert_class(expected_class, actual, test_name)
    @test_count += 1
    if actual.is_a?(expected_class)
      @pass_count += 1
      puts "✓ #{test_name}"
    else
      @fail_count += 1
      puts "✗ #{test_name}"
      puts "  Expected class: #{expected_class}"
      puts "  Actual class: #{actual.class}"
    end
  end

  def assert_error_raised(test_name, &block)
    @test_count += 1
    begin
      block.call
      @fail_count += 1
      puts "✗ #{test_name} - Expected error but none was raised"
    rescue => e
      @pass_count += 1
      puts "✓ #{test_name} - Error raised: #{e.message}"
    end
  end

  def parse_expression(input)
    lexer = Lexer.new(input)
    tokens = lexer.lexer
    parser = Parser.new(tokens)
    parser.parse_expr
  end

  def parse_statement(input)
    lexer = Lexer.new(input)
    tokens = lexer.lexer
    parser = Parser.new(tokens)
    parser.parse_stmt
  end

  def parse_program(input)
    lexer = Lexer.new(input)
    tokens = lexer.lexer
    parser = Parser.new(tokens)
    parser.parse_program
  end

  def test_literals
    puts "\n--- Testing Literal Parsing ---"
    
    # Integer literal
    result = parse_expression("123")
    assert_class(Primitive::Int, result, "Integer literal parsing")
    assert_equal(123, result.value, "Integer literal value")

    # Float literal
    result = parse_expression("3.14")
    assert_class(Primitive::Float, result, "Float literal parsing")
    assert_equal(3.14, result.value, "Float literal value")

    # Boolean literal
    result = parse_expression("true")
    assert_class(Primitive::Bool, result, "Boolean true literal parsing")
    assert_equal(true, result.value, "Boolean true value")

    result = parse_expression("false")
    assert_class(Primitive::Bool, result, "Boolean false literal parsing")
    assert_equal(false, result.value, "Boolean false value")

    # String literal
    result = parse_expression('"hello"')
    assert_class(Primitive::String, result, "String literal parsing")
    assert_equal("hello", result.value, "String literal value")

    # Null literal
    result = parse_expression("null")
    assert_class(Primitive::Null, result, "Null literal parsing")

    # Identifier
    result = parse_expression("variable")
    assert_class(Misc::Var_reference, result, "Identifier parsing")
    assert_equal("variable", result.node, "Identifier value")
  end

  def test_arithmetic_expressions
    puts "\n--- Testing Arithmetic Expression Parsing ---"
    
    # Addition
    result = parse_expression("2 + 3")
    assert_class(Operation::Add, result, "Addition expression parsing")
    assert_class(Primitive::Int, result.left_node, "Addition left operand")
    assert_class(Primitive::Int, result.right_node, "Addition right operand")

    # Subtraction
    result = parse_expression("5 - 2")
    assert_class(Operation::Subtract, result, "Subtraction expression parsing")

    # Multiplication
    result = parse_expression("3 * 4")
    assert_class(Operation::Multiply, result, "Multiplication expression parsing")

    # Division
    result = parse_expression("8 / 2")
    assert_class(Operation::Divide, result, "Division expression parsing")

    # Modulo
    result = parse_expression("7 % 3")
    assert_class(Operation::Modulo, result, "Modulo expression parsing")

    # Exponentiation
    result = parse_expression("2 ** 3")
    assert_class(Operation::Exponent, result, "Exponentiation expression parsing")
  end

  def test_logical_expressions
    puts "\n--- Testing Logical Expression Parsing ---"
    
    # Logical AND
    result = parse_expression("true && false")
    assert_class(Logical::And, result, "Logical AND expression parsing")
    assert_class(Primitive::Bool, result.left_node, "Logical AND left operand")
    assert_class(Primitive::Bool, result.right_node, "Logical AND right operand")

    # Logical OR
    result = parse_expression("true || false")
    assert_class(Logical::Or, result, "Logical OR expression parsing")

    # Logical NOT
    result = parse_expression("!true")
    assert_class(Logical::Not, result, "Logical NOT expression parsing")
    assert_class(Primitive::Bool, result.node, "Logical NOT operand")
  end

  def test_relational_expressions
    puts "\n--- Testing Relational Expression Parsing ---"
    
    # Equality
    result = parse_expression("5 == 5")
    assert_class(Relational::Equals, result, "Equality expression parsing")

    # Inequality
    result = parse_expression("5 != 3")
    assert_class(Relational::Not_equals, result, "Inequality expression parsing")

    # Less than
    result = parse_expression("3 < 5")
    assert_class(Relational::Less_than, result, "Less than expression parsing")

    # Less than or equal
    result = parse_expression("3 <= 5")
    assert_class(Relational::Less_than_or_equal, result, "Less than or equal expression parsing")

    # Greater than
    result = parse_expression("5 > 3")
    assert_class(Relational::Greater_than, result, "Greater than expression parsing")

    # Greater than or equal
    result = parse_expression("5 >= 3")
    assert_class(Relational::Greater_than_or_equal, result, "Greater than or equal expression parsing")
  end

  def test_bitwise_expressions
    puts "\n--- Testing Bitwise Expression Parsing ---"
    
    # Bitwise AND
    result = parse_expression("5 & 3")
    assert_class(Bitwise::And, result, "Bitwise AND expression parsing")

    # Bitwise OR
    result = parse_expression("5 | 3")
    assert_class(Bitwise::Or, result, "Bitwise OR expression parsing")

    # Bitwise XOR
    result = parse_expression("5 ^ 3")
    assert_class(Bitwise::Xor, result, "Bitwise XOR expression parsing")

    # Bitwise NOT
    result = parse_expression("~5")
    assert_class(Bitwise::Not, result, "Bitwise NOT expression parsing")

    # Left shift
    result = parse_expression("5 << 2")
    assert_class(Bitwise::Left_shift, result, "Left shift expression parsing")

    # Right shift
    result = parse_expression("5 >> 2")
    assert_class(Bitwise::Right_shift, result, "Right shift expression parsing")
  end

  def test_unary_operators
    puts "\n--- Testing Unary Operator Parsing ---"
    
    # Negation
    result = parse_expression("-5")
    assert_class(Operation::Negation, result, "Negation expression parsing")
    assert_class(Primitive::Int, result.node, "Negation operand")

    # Multiple unary operators
    result = parse_expression("--5")
    assert_class(Operation::Negation, result, "Double negation parsing")
    assert_class(Operation::Negation, result.node, "Inner negation")
  end

  def test_grouping
    puts "\n--- Testing Grouping Parsing ---"
    
    # Parentheses
    result = parse_expression("(2 + 3)")
    assert_class(Operation::Add, result, "Grouped addition parsing")
    assert_class(Primitive::Int, result.left_node, "Grouped addition left")
    assert_class(Primitive::Int, result.right_node, "Grouped addition right")

    # Nested parentheses
    result = parse_expression("((2 + 3) * 4)")
    assert_class(Operation::Multiply, result, "Nested grouping parsing")
    assert_class(Operation::Add, result.left_node, "Nested grouping left operand")
  end

  def test_assignment
    puts "\n--- Testing Assignment Parsing ---"
    
    result = parse_statement("x = 5;")
    assert_class(Misc::Assign_state, result, "Assignment statement parsing")
    assert_class(Misc::Var_reference, result.left_node, "Assignment left side")
    assert_class(Primitive::Int, result.right_node, "Assignment right side")
    assert_equal("x", result.left_node.node, "Assignment variable name")
    assert_equal(5, result.right_node.value, "Assignment value")
  end

  def test_print_statements
    puts "\n--- Testing Print Statement Parsing ---"
    
    result = parse_statement("print 42;")
    assert_class(Misc::Print, result, "Print statement parsing")
    assert_class(Primitive::Int, result.node, "Print statement operand")
    assert_equal(42, result.node.value, "Print statement value")
  end

  def test_blocks
    puts "\n--- Testing Block Parsing ---"
    
    result = parse_program("{ x = 5; print x; }")
    assert_class(Misc::Block, result, "Block parsing")
    assert_equal(2, result.node.length, "Block statement count")
    assert_class(Misc::Assign_state, result.node[0], "First block statement")
    assert_class(Misc::Print, result.node[1], "Second block statement")
  end

  def test_complex_expressions
    puts "\n--- Testing Complex Expression Parsing ---"
    
    # Mixed arithmetic and logical
    result = parse_expression("2 + 3 > 4 && true")
    assert_class(Logical::And, result, "Complex expression root")
    assert_class(Relational::Greater_than, result.left_node, "Complex expression left")
    assert_class(Primitive::Bool, result.right_node, "Complex expression right")

    # Multiple operations
    result = parse_expression("2 + 3 * 4 - 1")
    assert_class(Operation::Subtract, result, "Multiple operations root")
    assert_class(Operation::Add, result.left_node, "Multiple operations left")
    assert_class(Primitive::Int, result.right_node, "Multiple operations right")
  end

  def test_precedence
    puts "\n--- Testing Operator Precedence ---"
    
    # Multiplication should have higher precedence than addition
    result = parse_expression("2 + 3 * 4")
    assert_class(Operation::Add, result, "Precedence test root")
    assert_class(Primitive::Int, result.left_node, "Precedence test left")
    assert_class(Operation::Multiply, result.right_node, "Precedence test right")

    # Logical AND should have higher precedence than OR
    result = parse_expression("true || false && true")
    assert_class(Logical::Or, result, "Logical precedence test root")
    assert_class(Primitive::Bool, result.left_node, "Logical precedence test left")
    assert_class(Logical::And, result.right_node, "Logical precedence test right")
  end

  def test_error_cases
    puts "\n--- Testing Error Cases ---"
    
    # Missing semicolon
    assert_error_raised("Missing semicolon error") do
      parse_statement("x = 5")
    end

    # Missing closing parenthesis
    assert_error_raised("Missing closing parenthesis error") do
      parse_expression("(2 + 3")
    end

    # Missing closing brace
    assert_error_raised("Missing closing brace error") do
      parse_program("{ x = 5;")
    end

    # Unexpected token
    assert_error_raised("Unexpected token error") do
      parse_expression("2 +")
    end
  end
end

# Run the tests
if __FILE__ == $0
  ParserTest.new.run_all_tests
end
