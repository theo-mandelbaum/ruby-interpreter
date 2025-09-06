require_relative 'abstractions'

class Evaluator
    def initialize
        @symbol_table = {}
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
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float)) 
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value + right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value + right_primitive.value)
        end
        ret_val
    end

    def visit_subtract(node)
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value - right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value - right_primitive.value)
        end
        ret_val
    end

    def visit_multiply(node)
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value * right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value * right_primitive.value)
        end
        ret_val
    end

    def visit_divide(node)
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{node.left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{node.right_primitive.value} is not a float or integer"
        end

        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value / right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value / right_primitive.value)
        end
        ret_val
    end

    def visit_mod(node)
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value % right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value % right_primitive.value)
        end
        ret_val
    end

    def visit_exp(node)
        left_primitive = node.left_node.visit(self)
        if !(left_primitive.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float))
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if !(right_primitive.is_a?(Primitive::Int) || right_primitive.is_a?(Primitive::Float))
            raise "#{right_primitive.value} is not a float or integer"
        end

        if left_primitive.is_a?(Primitive::Float) || right_primitive.is_a?(Primitive::Float)
            ret_val = Primitive::Float.new(left_primitive.value ** right_primitive.value)
        else
            ret_val = Primitive::Int.new(left_primitive.value ** right_primitive.value)
        end
        ret_val
    end

    def visit_neg(node)
        primitive = node.node.visit(self)
        if !(primitive.is_a?(Primitive::Int) || primitive.is_a?(Primitive::Float))
            raise "#{primitive.value} is not a float or integer"
        end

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
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Bool)
            raise "#{primitive.value} is not a boolean"
        end

        Primitive::Bool.new(!primitive.value)
    end

    def visit_bit_and(node)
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
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Int)
            raise "#{primitive.value} is not a int"
        end

        Primitive::Int.new(~primitive.value)
    end

    def visit_left_shift(node)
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
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Float)
            raise "#{primitive.value} is not a float"
        end

        Primitive::Int.new(primitive.value.to_i)
    end

    def visit_int_to_float(node)
        primitive = node.node.visit(self)
        if !primitive.is_a?(Primitive::Int)
            raise "#{primitive.value} is not a int"
        end

        Primitive::Float.new(primitive.value.to_f)
    end

    def visit_var_ref(node)
        var_name = node.node.value
        if @symbol_table.key?(var_name)
            @symbol_table[var_name]
        else
            raise "Variable '#{var_name}' is not defined"
        end
    end

    def visit_print(node)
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

        puts Null
    end

    def visit_assign_st(node)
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

        if node.left_node.is_a?(Primitive::String)
            var_name = node.left_node.value
            @symbol_table[var_name] = right_primitive
        end
        
        puts right_primitive.value
    end

    def visit_block(node)
        result = nil
        node.node.each do |item|
            result = item.visit(self)
        end
        result
    end
end