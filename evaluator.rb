require_relative 'abstractions'

class Evaluator
    def initialize(runtime)
        @runtime = runtime
    end

    def visit_int(node)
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

        primitive
    end

    def visit_return(node)
        # Type checks
        if node.node.nil?
            primitive = Primitive::Null.new(nil)
        else
            primitive = node.node.visit(self)
        end
        if !(
            primitive.is_a?(Primitive::Int) ||
            primitive.is_a?(Primitive::Float) ||
            primitive.is_a?(Primitive::Bool) ||
            primitive.is_a?(Primitive::String) ||
            primitive.is_a?(Primitive::Null)
            )
            raise "#{primitive.value} not a primitive type"
        end

        throw :return, primitive
    end

    def visit_assign_st(node)
        # Type checks
        right_primitive = evaluate(node.right_node)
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
        # The parser wraps identifiers in a Var_reference whose .node is a Primitive::String
        if node.left_node.is_a?(Misc::Var_reference)
            var_name = node.left_node.node.value
            @runtime.set_var(var_name, right_primitive)
        elsif node.left_node.is_a?(Primitive::String)
            var_name = node.left_node.value
            @runtime.set_var(var_name, right_primitive)
        elsif node.left_node.is_a?(Misc::Var_reference)
            var_name = node.left_node.node.value
            @runtime.set_var(var_name, right_primitive)
        end

        right_primitive
    end

    def visit_block(node)
        # Loop through all the statements of a block and evaluate them
        # Catch any thrown :return so returns inside blocks (including top-level)
        # don't become uncaught. If a :return is thrown, catch returns the
        # primitive value directly.
        result = catch(:return) do
            res = Primitive::Null.new(nil, node.start_idx, node.end_idx)
            node.node.each do |item|
                res = item.visit(self)
            end
            res
        end
        result
    end

    def visit_token(node)
        node
    end

    def visit_cond_if(node)
        condition_value = evaluate(node.condition)

        if !condition_value.is_a?(Primitive::Bool)
            raise "Condition must evaluate to a boolean"
        end

        if condition_value.value
            return evaluate(node.then_body)
        end

        node.elsif_nodes.each do |elsif_node|
            elsif_value = evaluate(elsif_node.condition)

            if !elsif_value.is_a?(Primitive::Bool)
                raise "Condition must evaluate to a boolean"
            end

            if elsif_value.value
                return evaluate(elsif_node.body)
            end
        end

        if node.else_node
            return evaluate(node.else_node.body)
        end

        Primitive::Null.new(nil)
        end

    # Uhh, why is this blank?
    def visit_cond_elsif(node)
    end

    # This method demonstrates that you don't need an else node type. It
    # contributes nothing.
    def visit_cond_else(node)
        evaluate(node.body)
    end

    def visit_while(node)
        old_runtime = @runtime
        loop_runtime = Misc::Runtime.new(nil, nil, old_runtime)
        @runtime = loop_runtime

        last_value = nil
        # This algorithm is a loop-and-a-half, meaning the condition must be
        # checked between some of the repeated code. Ruby's loop is made for
        # this kind of algorithm.
        while true
            condition_value = evaluate(node.condition)
            if condition_value.is_a?(Primitive::Bool)
                break unless condition_value.value
            else
                break
            end
            last_value = node.body.visit(self)
        end

        @runtime = old_runtime
        last_value
    end


    def visit_for_each(node)
        start_val = evaluate(node.start_expr).value
        end_val = evaluate(node.end_expr).value
        last_value = nil

        old_runtime = @runtime

        loop_runtime = Misc::Runtime.new(nil, nil, old_runtime)
        @runtime = loop_runtime

        (start_val..end_val).each do |i|
            # Store the variables with their key as our string value
            # That way it can later be looked up using our primitive
            var_key = if node.var_name.is_a?(Primitive::String)
                          node.var_name.value
                      else
                          node.var_name
                      end
            @runtime.set_var(var_key, Primitive::Int.new(i))
            last_value = node.body.visit(self)
        end

        @runtime = old_runtime

        last_value
    end

    def visit_unary_op(node)
        case node.operator
        when '++'
            var_name = node.operand.node.value
            current_val = @runtime.get_var(var_name)
            @runtime.set_var(var_name, current_val + 1)
            return current_val
        when '--'
            var_name = node.operand.node.value
            current_val = @runtime.get_var(var_name)
            @runtime.set_var(var_name, current_val - 1)
            return current_val
        else
            raise "Unknown unary operator #{node.operator}"
        end
    end
    
    def visit_fn_def(node)
        func_name = node.name.node.value
        @runtime.add_func(func_name, node)
    end

    def visit_fn_call(node)
        fn = @runtime.get_func(node.name)
        new_runtime = Misc::Runtime.new(nil, nil, @runtime)

        # Why if the formals and actuals have different sizes?
        node.parameters.each_with_index do |arg, i|
            param_name = fn.parameters[i].node.value
            arg_val = arg.visit(self)
            new_runtime.set_var(param_name, arg_val)
        end

        old_runtime = @runtime
        @runtime = new_runtime

        result = catch(:return) do
            fn.body.visit(self)
        end

        @runtime = old_runtime
        result
    end

    def evaluate(node)
        node.visit(self)
    end
end
