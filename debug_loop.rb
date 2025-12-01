#!/usr/bin/env ruby

# Minimal test without debug gem
require_relative 'abstractions'

# Create a simple for-each loop AST manually
var_name = Primitive::String.new("i")
start_expr = Primitive::Int.new(0)
end_expr = Primitive::Int.new(5)

# Create loop body: print i
loop_body = Misc::Block.new([
  Misc::Print.new(Misc::Var_reference.new(Primitive::String.new("i")))
])

loop_node = Loop::ForEach.new(var_name, start_expr, end_expr, loop_body)

# Now manually test the evaluator logic
runtime = Misc::Runtime.new
evaluator = Evaluator.new(runtime)

puts "Testing loop with var_name=#{var_name.inspect}"
puts "var_name.is_a?(Primitive::String) = #{var_name.is_a?(Primitive::String)}"

# Manually run the loop logic
start_val = start_expr.value
end_val = end_expr.value
puts "Loop range: #{start_val}..#{end_val}"

old_runtime = evaluator.instance_variable_get(:@runtime)
loop_runtime = Misc::Runtime.new(nil, nil, old_runtime)

(start_val..end_val).each do |i|
  var_key = if var_name.is_a?(Primitive::String)
    puts "  Setting var with key: #{var_name.value} = #{i}"
    var_name.value
  else
    puts "  Setting var with key: #{var_name} = #{i} (not a Primitive::String!)"
    var_name
  end
  loop_runtime.set_var(var_key, Primitive::Int.new(i))
  puts "  Stored: #{var_key} => #{loop_runtime.get_var(var_key).inspect}"
end

puts "\nVariables stored in loop_runtime:"
loop_runtime.instance_variable_get(:@variables).each do |k, v|
  puts "  #{k.inspect} => #{v.inspect}"
end
