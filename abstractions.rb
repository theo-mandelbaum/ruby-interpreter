require_relative 'evaluator'

module Primitive
    class Int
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
end

module Logical
    class And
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

    class Assign_state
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

    class Runtime
        attr_accessor :node, :start_idx, :end_idx

        def initialize(start_idx = nil, end_idx = nil)
            @variables = {}
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def set_var(name, value)
            @variables[name] = value
        end

        def get_var(name)
            if @variables.key?(name)
                @variables[name]
            else
                raise "Variable '#{name}' is not defined"
            end
        end
    end

    # Why is Token in with the AST nodes? It's purely a lexer/parser entity.
    # Also, why are there two starts and two ends? This code feels like it was
    # generated by an unthinking machine rather than a thoughtful human. I
    # don't really know, though.
    class Token
        attr_accessor :type, :src, :start, :end, :start_idx, :end_idx

        def initialize(type, src, start, ending, start_idx = nil, end_idx = nil)
            @type = type
            @src = src
            @start = start
            @end = ending
            @start_idx = start_idx
            @end_idx = end_idx
        end

        def visit(visitor)
            visitor.visit_token(self)
        end
    end
end
