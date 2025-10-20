require_relative '../abstractions'
require_relative '../evaluator'

# Create evaluator
evaluator = Evaluator.new

puts "=== Testing Evaluator ==="
puts

# Test primitive types
puts "--- Testing Primitive Types ---"
int_node = Primitive::Int.new(42)
float_node = Primitive::Float.new(3.14)
bool_node = Primitive::Bool.new(true)
string_node = Primitive::String.new("hello")
null_node = Primitive::Null.new(nil)

puts "Int: #{int_node.visit(evaluator).value}"
puts "Float: #{float_node.visit(evaluator).value}"
puts "Bool: #{bool_node.visit(evaluator).value}"
puts "String: #{string_node.visit(evaluator).value}"
puts "Null: #{null_node.visit(evaluator).value}"
puts

# Test arithmetic operations
puts "--- Testing Arithmetic Operations ---"
add_node = Operation::Add.new(Primitive::Int.new(3), Primitive::Int.new(4))
puts "3 + 4 = #{add_node.visit(evaluator).value}"

subtract_node = Operation::Subtract.new(Primitive::Int.new(10), Primitive::Int.new(3))
puts "10 - 3 = #{subtract_node.visit(evaluator).value}"

multiply_node = Operation::Multiply.new(Primitive::Int.new(5), Primitive::Int.new(6))
puts "5 * 6 = #{multiply_node.visit(evaluator).value}"

divide_node = Operation::Divide.new(Primitive::Int.new(15), Primitive::Int.new(3))
puts "15 / 3 = #{divide_node.visit(evaluator).value}"

mod_node = Operation::Modulo.new(Primitive::Int.new(17), Primitive::Int.new(5))
puts "17 % 5 = #{mod_node.visit(evaluator).value}"

exp_node = Operation::Exponent.new(Primitive::Int.new(2), Primitive::Int.new(3))
puts "2 ** 3 = #{exp_node.visit(evaluator).value}"

neg_node = Operation::Negation.new(Primitive::Int.new(5))
puts "-5 = #{neg_node.visit(evaluator).value}"
puts

# Test mixed int/float operations
puts "--- Testing Mixed Int/Float Operations ---"
mixed_add = Operation::Add.new(Primitive::Int.new(5), Primitive::Float.new(2.5))
puts "5 + 2.5 = #{mixed_add.visit(evaluator).value}"

mixed_multiply = Operation::Multiply.new(Primitive::Float.new(3.14), Primitive::Int.new(2))
puts "3.14 * 2 = #{mixed_multiply.visit(evaluator).value}"
puts

# Test logical operations
puts "--- Testing Logical Operations ---"
log_and_node = Logical::And.new(Primitive::Bool.new(true), Primitive::Bool.new(false))
puts "true && false = #{log_and_node.visit(evaluator).value}"

log_or_node = Logical::Or.new(Primitive::Bool.new(true), Primitive::Bool.new(false))
puts "true || false = #{log_or_node.visit(evaluator).value}"

log_not_node = Logical::Not.new(Primitive::Bool.new(true))
puts "!true = #{log_not_node.visit(evaluator).value}"
puts

# Test bitwise operations
puts "--- Testing Bitwise Operations ---"
bit_and_node = Bitwise::And.new(Primitive::Int.new(5), Primitive::Int.new(3))
puts "5 & 3 = #{bit_and_node.visit(evaluator).value}"

bit_or_node = Bitwise::Or.new(Primitive::Int.new(5), Primitive::Int.new(3))
puts "5 | 3 = #{bit_or_node.visit(evaluator).value}"

xor_node = Bitwise::Xor.new(Primitive::Int.new(5), Primitive::Int.new(3))
puts "5 ^ 3 = #{xor_node.visit(evaluator).value}"

bit_not_node = Bitwise::Not.new(Primitive::Int.new(5))
puts "~5 = #{bit_not_node.visit(evaluator).value}"

left_shift_node = Bitwise::Left_shift.new(Primitive::Int.new(4), Primitive::Int.new(2))
puts "4 << 2 = #{left_shift_node.visit(evaluator).value}"

right_shift_node = Bitwise::Right_shift.new(Primitive::Int.new(16), Primitive::Int.new(2))
puts "16 >> 2 = #{right_shift_node.visit(evaluator).value}"
puts

# Test relational operations
puts "--- Testing Relational Operations ---"
equals_node = Relational::Equals.new(Primitive::Int.new(5), Primitive::Int.new(5))
puts "5 == 5 = #{equals_node.visit(evaluator).value}"

not_equals_node = Relational::Not_equals.new(Primitive::Int.new(5), Primitive::Int.new(3))
puts "5 != 3 = #{not_equals_node.visit(evaluator).value}"

less_than_node = Relational::Less_than.new(Primitive::Int.new(3), Primitive::Int.new(5))
puts "3 < 5 = #{less_than_node.visit(evaluator).value}"

less_than_eql_node = Relational::Less_than_or_equal.new(Primitive::Int.new(5), Primitive::Int.new(5))
puts "5 <= 5 = #{less_than_eql_node.visit(evaluator).value}"

greater_than_node = Relational::Greater_than.new(Primitive::Int.new(7), Primitive::Int.new(3))
puts "7 > 3 = #{greater_than_node.visit(evaluator).value}"

greater_than_eql_node = Relational::Greater_than_or_equal.new(Primitive::Int.new(5), Primitive::Int.new(5))
puts "5 >= 5 = #{greater_than_eql_node.visit(evaluator).value}"
puts

# Test casting operations
puts "--- Testing Casting Operations ---"
float_to_int_node = Casting::Float_to_int.new(Primitive::Float.new(3.7))
puts "int(3.7) = #{float_to_int_node.visit(evaluator).value}"

int_to_float_node = Casting::Int_to_float.new(Primitive::Int.new(5))
puts "float(5) = #{int_to_float_node.visit(evaluator).value}"
puts

# Test complex expressions
puts "--- Testing Complex Expressions ---"
# (2 + 3) * 4
complex_node = Operation::Multiply.new(
    Operation::Add.new(Primitive::Int.new(2), Primitive::Int.new(3)),
    Primitive::Int.new(4)
)
puts "(2 + 3) * 4 = #{complex_node.visit(evaluator).value}"

# (10 - 2) / (3 + 1)
complex_node2 = Operation::Divide.new(
    Operation::Subtract.new(Primitive::Int.new(10), Primitive::Int.new(2)),
    Operation::Add.new(Primitive::Int.new(3), Primitive::Int.new(1))
)
puts "(10 - 2) / (3 + 1) = #{complex_node2.visit(evaluator).value}"
puts

# Test error handling (commented out to avoid crashes)
puts "--- Error Handling Tests (commented out) ---"
puts "# Uncomment the following lines to test error handling:"
puts "# bad_add = Operation::Add.new(Primitive::Bool.new(true), Primitive::Int.new(5))"
puts "# bad_add.visit(evaluator)  # Should raise an error"
puts "# bad_log_and = Logical::And.new(Primitive::Int.new(5), Primitive::Bool.new(true))"
puts "# bad_log_and.visit(evaluator)  # Should raise an error"

# Test variable assignment and reference
puts "--- Testing Variable Assignment and Reference ---"
# Assign: x = 42
assign_node = Misc::Assign_state.new(
    Primitive::String.new("x"),
    Primitive::Int.new(42)
)
assign_node.visit(evaluator)

# Reference: x
var_ref_node = Misc::Var_reference.new(Primitive::String.new("x"))
result = var_ref_node.visit(evaluator)
puts "x = #{result.value}"

# Assign: y = 3.14
assign_node2 = Misc::Assign_state.new(
    Primitive::String.new("y"),
    Primitive::Float.new(3.14)
)
assign_node2.visit(evaluator)

# Reference: y
var_ref_node2 = Misc::Var_reference.new(Primitive::String.new("y"))
result2 = var_ref_node2.visit(evaluator)
puts "y = #{result2.value}"

# Use variable in expression: x + 10
expr_node = Operation::Add.new(
    Misc::Var_reference.new(Primitive::String.new("x")),
    Primitive::Int.new(10)
)
result3 = expr_node.visit(evaluator)
puts "x + 10 = #{result3.value}"

puts
puts "All tests completed!"
