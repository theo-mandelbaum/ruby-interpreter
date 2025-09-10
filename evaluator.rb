require_relative 'abstractions'

class Evaluator
    def initialize(runtime)
        @runtime = runtime
    end

    def visit_int(node)
        # Yes, primitives are already primitives. Plus they're immutable, so
        # there's no danger of the node getting modified. We might as well just
        # return the node as is.
        node
    end

    def visit_float(node)
        node
    end

    def visit_bool(node)
        node
    end

    def visit_string(node)
        node
    end

    def visit_null(node)
        node
    end

    def visit_add(node)
        # This captures the pattern nicely: recursively evaluate the operands,
        # typecheck, combine, and return a new primitive.
        # Type check the left node
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float)) 
            raise "#{left_primitive.value} is not a float or integer"
        end

        # Type check the right node
        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        # Output changes based on input type
        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value + right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value + right_primitive.value)
        end
        ret_val
    end

    def visit_subtract(node)
        # Type check the left node
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        # Type check the right node
        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        # Output changes based on input type
        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value - right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value - right_primitive.value)
        end
        ret_val
    end

    def visit_multiply(node)
        # Type check
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        # Set return type
        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value * right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value * right_primitive.value)
        end
        ret_val
    end

    def visit_divide(node)
        # Type check
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        # Set return type
        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value / right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value / right_primitive.value)
        end
        ret_val
    end

    def visit_mod(node)
        # Type check
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        # Set return type
        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value % right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value % right_primitive.value)
        end
        ret_val
    end

    def visit_exp(node)
        # Type check
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        # Set return type
        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value ** right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value ** right_primitive.value)
        end
        ret_val
    end

    def visit_neg(node)
        # Type check
        primitive = node.node.visit(self)
        if !(primitive.is_a?(Primitive::Int) || primitive.is_a?(Primitive::Float))
            raise "#{primitive.value} is not a float or integer"
        end

        # Set return type
        if primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(-primitive.value)
        else
            ret_val = Primitive::Int.new(-primitive.value)
        end
        ret_val
    end

    def visit_log_and(node)
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Bool)
            raise "#{left_primitive.value} is not a boolean"
        end

        # The logical AND and OR operations should short-circuit. If the first
        # operand is enough to determine the result, the second operand should
        # not be evaluated.
        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Bool)
            raise "#{right_primitive.value} is not a boolean"
        end

        Primitive::Bool.new(left_primitive.value && right_primitive.value)
    end

    def visit_log_or(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Bool)
            raise "#{left_primitive.value} is not a boolean"
        end

        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Bool)
            raise "#{right_primitive.value} is not a boolean"
        end

        Primitive::Bool.new(left_primitive.value || right_primitive.value)
    end

    def visit_log_not(node)
        # Type checks
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Bool)
            raise "#{primitive.value} is not a boolean"
        end

        Primitive::Bool.new(!primitive.value)
    end

    def visit_bit_and(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Int)
            raise "#{left_primitive.value} is not a int"
        end

        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Int)
            raise "#{right_primitive.value} is not a int"
        end

        Primitive::Int.new(left_primitive.value & right_primitive.value)
    end
    
    def visit_bit_or(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Int)
            raise "#{left_primitive.value} is not a int"
        end

        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Int)
            raise "#{right_primitive.value} is not a int"
        end

        Primitive::Int.new(left_primitive.value | right_primitive.value)
    end

    def visit_xor(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Int)
            raise "#{left_primitive.value} is not a int"
        end

        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Int)
            raise "#{right_primitive.value} is not a int"
        end

        Primitive::Int.new(left_primitive.value ^ right_primitive.value)
    end

    def visit_bit_not(node)
        # Type checks
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Int)
            raise "#{primitive.value} is not a int"
        end

        Primitive::Int.new(~primitive.value)
    end

    def visit_left_shift(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Int)
            raise "#{left_primitive.value} is not a int"
        end

        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Int)
            raise "#{right_primitive.value} is not a int"
        end

        Primitive::Int.new(left_primitive.value << right_primitive.value)
    end

    def visit_right_shift(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !left_primitive.is_a?(Primitive::Int)
            raise "#{left_primitive.value} is not a int"
        end

        right_primitive = node.right_node.visit(self)
        if !right_primitive.is_a?(Primitive::Int)
            raise "#{right_primitive.value} is not a int"
        end

        Primitive::Int.new(left_primitive.value >> right_primitive.value)
    end

    def visit_eql(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        # Assuming you've honored the interface, visit always returns a
        # primitive. No need to check that it does.
        if !(
            left_primitive.is_a?(Primitive::Int) ||
            left_primitive.is_a?(Primitive::Float) ||
            left_primitive.is_a?(Primitive::Bool) ||
            left_primitive.is_a?(Primitive::String) ||
            left_primitive.is_a?(Primitive::Null)
            )
            raise "#{left_primitive.value} not a primitive type"
        end

        right_primitive = node.right_node.visit(self)
        if !(
            right_primitive.is_a?(Primitive::Int) ||
            right_primitive.is_a?(Primitive::Float) ||
            right_primitive.is_a?(Primitive::Bool) ||
            right_primitive.is_a?(Primitive::String) ||
            right_primitive.is_a?(Primitive::Null)
            )
            raise "#{right_primitive.value} not a primitive type"
        end

        # Should 4 == 4.0? Consider expecting the types to be the same. Some
        # languages force type equality, since that's usually what we want.
        Primitive::Bool.new(left_primitive.value == right_primitive.value)
    end

    def visit_not_eql(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !(
            left_primitive.is_a?(Primitive::Int) ||
            left_primitive.is_a?(Primitive::Float) ||
            left_primitive.is_a?(Primitive::Bool) ||
            left_primitive.is_a?(Primitive::String) ||
            left_primitive.is_a?(Primitive::Null)
            )
            raise "#{left_primitive.value} not a primitive type"
        end

        right_primitive = node.right_node.visit(self)
        if !(
            right_primitive.is_a?(Primitive::Int) ||
            right_primitive.is_a?(Primitive::Float) ||
            right_primitive.is_a?(Primitive::Bool) ||
            right_primitive.is_a?(Primitive::String) ||
            right_primitive.is_a?(Primitive::Null)
            )
            raise "#{right_primitive.value} not a primitive type"
        end

        Primitive::Bool.new(left_primitive.value != right_primitive.value)
    end

    def visit_less_than(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} not an int or a float"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} not an int or a float"
        end

        Primitive::Bool.new(left_primitive.value < right_primitive.value)
    end

    def visit_less_than_eql(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} not an int or a float"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} not an int or a float"
        end

        Primitive::Bool.new(left_primitive.value <= right_primitive.value)
    end

    def visit_great_than(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} not an int or a float"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} not an int or a float"
        end
        
        Primitive::Bool.new(left_primitive.value > right_primitive.value)
    end

    def visit_great_than_eql(node)
        # Type checks
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} not an int or a float"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} not an int or a float"
        end
        
        Primitive::Bool.new(left_primitive.value >= right_primitive.value)
    end

    def visit_float_to_int(node)
        # Type checks
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Float)
            raise "#{primitive.value} is not a float"
        end

        Primitive::Int.new(primitive.value.to_i)
    end

    def visit_int_to_float(node)
        # Type checks
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Int)
            raise "#{primitive.value} is not a int"
        end

        Primitive::Float.new(primitive.value.to_f)
    end

    def visit_var_ref(node)
        # Retrieve our variables from the runtime 'variable' hash table
        var_name = node.node.value
        @runtime.get_var(var_name)
    end

    def visit_print(node)
        # Type checks
        primitive = node.node.visit(self)
        if !(
            primitive.is_a?(Primitive::Int) ||
            primitive.is_a?(Primitive::Float) ||
            primitive.is_a?(Primitive::Bool) ||
            primitive.is_a?(Primitive::String) ||
            primitive.is_a?(Primitive::Null)
            )
            raise "#{primitive.value} not a primitive type"
        end

        puts primitive.value
        primitive
    end

    def visit_assign_st(node)
        # Type checks
        right_primitive = node.right_node.visit(self)
        if !(
            right_primitive.is_a?(Primitive::Int) ||
            right_primitive.is_a?(Primitive::Float) ||
            right_primitive.is_a?(Primitive::Bool) ||
            right_primitive.is_a?(Primitive::String) ||
            right_primitive.is_a?(Primitive::Null)
            )
            raise "#{right_primitive.value} not a primitive type"
        end

        # Create the key, value pair for a variable in the 'variables' hash table
        if node.left_node.is_a?(Primitive::String)
            var_name = node.left_node.value
            @runtime.set_var(var_name, right_primitive)
        end
        
        puts right_primitive.value
    end

    def visit_block(node)
        # Loop through all the statements of a block and evaluate them
        # Return a model primitive, always. nil is not a model primitive.
        result = nil
        node.node.each do |item|
            result = item.visit(self)
        end
        result
    end
end
