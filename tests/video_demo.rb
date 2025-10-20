require_relative '../parser'
require_relative '../lexer/lexer'
require_relative '../abstractions'

puts "=== Parser Test Suite ===\n\n"

# Programs to test
programs = {
  "Arithmetic Programs" => [
    "print 5 + 2;",
    "print 10 * 6 - 10 % 4;",
    "print (5 + 2) * 3 % 4;",
    "print ~6;",
    "print 2 ** 9;",
    "print 45 & ---(1 + 3);",
    "9 << 1;"
  ],
  "Logic Programs" => [
    "print 8 >= 7 + 1;",
    "print !!!!false;",
    "print true || !false;",
    "print (5 > 3) && !(2 > 8);"
  ],
  "Variables Programs" => [
    "x = 5;",
    "print x + x * x;",
    "x = 999;",
    "print x;"
  ]
}

# AST printer helper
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
    # Access internal statements safely
    stmts = node.instance_variable_get(:@stmts) || []
    stmts.each { |stmt| print_ast(stmt, indent + 1) }
  else
    # Binary or unary operations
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

# Run tests
programs.each do |category, progs|
  puts "=== #{category} ===\n\n"
  progs.each do |prog|
    puts "Input: #{prog.inspect}"
    begin
      lexer = Lexer.new(prog)
      tokens = lexer.lexer
      puts "Tokens: #{tokens.map { |t| "#{t.type}('#{t.src}')" }.join(' ')}"

      parser = Parser.new(tokens)
      # Parse everything as a program (handles print, assignment, blocks)
      result = parser.parse_program

      puts "Parsed as: Program"
      puts "AST:"
      print_ast(result)
    rescue => e
      puts "Error: #{e.message}"
    end
    puts "-" * 50
  end
  puts "\n"
end
