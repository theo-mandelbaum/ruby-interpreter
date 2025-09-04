require_relative 'abstractions'
require_relative 'evaluator'

# Create primitive nodes
left = Primitive::Int.new(3)
right = Primitive::Int.new(4)

# Create an add operation node
add_node = Operation::Add.new(left, right)

# Create evaluator
evaluator = Evaluator.new

# Evaluate and print result
result = add_node.visit(evaluator)
puts result.value  # Should print 7
