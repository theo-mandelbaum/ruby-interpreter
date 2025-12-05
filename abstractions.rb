require_relative 'evaluator'

module ASTComparable
  def ==(other)
    return false unless other.class == self.class
    instance_variables.all? do |ivar|
      instance_variable_get(ivar) == other.instance_variable_get(ivar)
    end
  end
end

module Primitive
    class Int
        include ASTComparable
        attr_accessor :value, :start_idx, :end_idx

        def initialize(value, start_idx = nil, end_idx = nil)
            @value = value
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_int(self)
        end
    end

    class Float
        include ASTComparable
        attr_accessor :value, :start_idx, :end_idx

        def initialize(value, start_idx = nil, end_idx = nil)
            @value = value
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_float(self)
        end
    end

    class Bool
        include ASTComparable
        attr_accessor :value, :start_idx, :end_idx

        def initialize(value, start_idx = nil, end_idx = nil)
            @value = value
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_bool(self)
        end
    end

    class String
        include ASTComparable
        attr_accessor :value, :start_idx, :end_idx

        def initialize(value, start_idx = nil, end_idx = nil)
            @value = value
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_string(self)
        end
    end

    class Null
        include ASTComparable
        attr_accessor :value, :start_idx, :end_idx

        def initialize(value, start_idx = nil, end_idx = nil)
            @value = value
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_null(self)
        end
    end
end

module Operation
    class Add
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_add(self)
        end
    end

    class Subtract
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_subtract(self)
        end
    end

    class Multiply
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_multiply(self)
        end
    end

    class Divide
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_divide(self)
        end
    end

    class Modulo
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_mod(self)
        end
    end

    class Exponent
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_exp(self)
        end
    end

    class Negation
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_neg(self)
        end
    end

    class Increment
        def initialize(var_ref, start_idx, end_idx)
            @var_ref = var_ref
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(evaluator)
            val = evaluator.runtime.get_var(@var_ref.node.node.value)
            evaluator.runtime.set_var(@var_ref.node.node.value, val + 1)
            val
        end
    end

    class Decrement
        def initialize(var_ref, start_idx, end_idx)
            @var_ref = var_ref
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(evaluator)
            val = evaluator.runtime.get_var(@var_ref.node.node.value)
            evaluator.runtime.set_var(@var_ref.node.node.value, val - 1)
            val
        end
    end
end

module Logical
    class And
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_log_and(self)
        end
    end

    class Or
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_log_or(self)
        end
    end

    class Not
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_log_not(self)
        end
    end
end

module Bitwise
    class And
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_bit_and(self)
        end
    end

    class Or
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_bit_or(self)
        end
    end

    class Xor
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_xor(self)
        end
    end

    class Not
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_bit_not(self)
        end
    end

    class Left_shift
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_left_shift(self)
        end
    end

    class Right_shift
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_right_shift(self)
        end
    end
end

module Relational
    class Equals
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_eql(self)
        end
    end

    class Not_equals
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_not_eql(self)
        end
    end

    class Less_than
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_less_than(self)
        end
    end

    class Less_than_or_equal
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_less_than_eql(self)
        end
    end

    class Greater_than
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_great_than(self)
        end
    end

    class Greater_than_or_equal
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_great_than_eql(self)
        end
    end
end

module Casting
    class Float_to_int
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_float_to_int(self)
        end
    end

    class Int_to_float
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_int_to_float(self)
        end
    end
end

module Misc
    class Var_reference
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_var_ref(self)
        end
    end

    class Print
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_print(self)
        end
    end

    class Return
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_return(self)
        end
    end

    class Assign_state
        include ASTComparable
        attr_accessor :left_node, :right_node, :start_idx, :end_idx

        def initialize(left_node, right_node, start_idx = nil, end_idx = nil)
            @left_node = left_node
            @right_node = right_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_assign_st(self)
        end
    end

    class Block
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx

        def initialize(node, start_idx = nil, end_idx = nil)
            @node = node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_block(self)
        end
    end

    # Runtime should be part of the model definition. It's purely an evaluation
    # concept. It isn't a node and doesn't have a source code location.
    class Runtime
        include ASTComparable
        attr_accessor :node, :start_idx, :end_idx, :parent

        def initialize(start_idx = nil, end_idx = nil, parent = nil)
            @variables = {}
            @functions = {}
            @start_idx = start_idx
            @end_idx = end_idx
            @parent = parent
        end

        def add_func(name, node)
            @functions[name] = node
        end

        def get_func(name)
            # If the function doesn't exist, return nil. The caller should
            # decide if that's an error or not, since it's closer to the user.
            if @functions.key?(name)
                @functions[name]
            elsif @parent
                @parent.get_func(name)
            else
                raise "Function '#{name}' is not defined"
            end
        end

        def set_var(name, value)
            if @parent && @parent.has_var?(name)
                @parent.set_var(name, value)
            else
                @variables[name] = value
            end
        end

        def has_var?(name)
            if @variables.key?(name)
                true
            elsif @parent
                @parent.has_var?(name)
            else
                false
            end
        end

        def get_var(name)
            if @variables.key?(name)
                @variables[name]
            elsif @parent
                @parent.get_var(name)
            else
                raise "Variable '#{name}' is not defined"
            end
        end
    end
end

module Conditional
    # Building a language is hard, but I'm amazed at how much simpler it is to
    # extend one: just add some keywords or operators to the lexer, some new
    # parsing methods, and some model classes.
    class If
        include ASTComparable
        attr_accessor :condition, :then_body, :elsif_nodes, :else_node, :start_idx, :end_idx

        def initialize(condition, then_body, elsif_nodes = [], else_node = nil, start_idx = nil, end_idx = nil)
            @condition = condition
            @then_body = then_body
            @elsif_nodes = elsif_nodes
            @else_node = else_node
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_cond_if(self)
        end
    end

    class Elsif
        include ASTComparable
        attr_accessor :condition, :body, :start_idx, :end_idx

        def initialize(condition, body, start_idx = nil, end_idx = nil)
            @condition = condition
            @body = body
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_cond_elsif(self)
        end
    end

    # Elsif doesn't need its own node type. It's just a block, for which you should already
    # have a node type.
    class Else
        include ASTComparable
        attr_accessor :body, :start_idx, :end_idx

        def initialize(body, start_idx = nil, end_idx = nil)
            @body = body
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_cond_else(self)
        end
    end
end

module Loop
    class While
        include ASTComparable
        attr_accessor :condition, :body, :start_idx, :end_idx

        def initialize(condition, body, start_idx = nil, end_idx = nil)
            @condition = condition
            @body = body
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_while(self)
        end
    end

    class ForEach
        include ASTComparable
        attr_accessor :var_name, :start_expr, :end_expr, :body, :start_idx, :end_idx

        def initialize(var_name, start_expr, end_expr, body, start_idx = nil, end_idx = nil)
            @var_name = var_name
            @start_expr = start_expr
            @end_expr = end_expr
            @body = body
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_for_each(self)
        end
    end
end

module Function
    class Definition
        include ASTComparable
        attr_accessor :name, :parameters, :body, :start_idx, :end_idx

        def initialize(name, body, parameters = [], start_idx = nil, end_idx = nil)
            @name = name
            @parameters = parameters
            @body = body
            @start_idx = start_idx
            @end_idx = end_idx
        end
        
        def visit(visitor)
            visitor.visit_fn_def(self)
        end
    end

    class Call
        include ASTComparable
        attr_accessor :name, :parameters, :body, :start_idx, :end_idx

        def initialize(name, parameters = [], start_idx = nil, end_idx = nil)
            @name = name
            @parameters = parameters
            @start_idx = start_idx
            @end_idx = end_idx
        end
        
        def visit(visitor)
            visitor.visit_fn_call(self)
        end
    end
end

module Tokenization
    # What is this doing here? Tokenization is a lexing concept. It doesn't belong in the
    # model.
    class Token
        include ASTComparable
        attr_accessor :type, :src, :start_idx, :end_idx

        def initialize(type, src, start_idx = nil, end_idx = nil)
            @type = type
            @src = src
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_token(self)
        end
    end
end
