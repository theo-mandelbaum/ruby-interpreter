require_relative 'abstractions'

class Evaluator
    def visit_int(node)
        node
    end

    def visit_float(node)
        node
    end

    def visit_add(node)
        left_primitive = node.left_node.visit(self)
        if left_primitive.value.is_a?(Primitive::Int) || left_primitive.is_a?(Primitive::Float) 
            raise "#{node.left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if right_primitive.value.is_a?(Primitive::Int) || right_primitive.value.is_a?(Primitive::Float)
            raise "#{right_primitive.value} is not a float or integer"
        end

        Primitive::Int.new(left_primitive.value + right_primitive.value)
    end

    def visit_subtract(node)
        left_primitive = node.left_node.visit(self)
        if left_primitive.value.is_a?(Primitive::Int) || left_primitive.value.is_a?(Primitive::Float) 
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if right_primitive.value.is_a?(Primitive::Int) || right_primitive.value.is_a?(Primitive::Float)
            raise "#{right_primitive.value} is not a float or integer"
        end

        Primitive::Int.new(left_primitive.value - right_primitive.value)
    end

    def visit_multiply(node)
        left_primitive = node.left_node.visit(self)
        if left_primitive.value.is_a?(Primitive::Int) || left_primitive.value.is_a?(Primitive::Float) 
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if right_primitive.value.is_a?(Primitive::Int) || right_primitive.value.is_a?(Primitive::Float)
            raise "#{right_primitive.value} is not a float or integer"
        end

        Primitive::Int.new(left_primitive.value * right_primitive.value)
    end

    def visit_divide(node)
        left_primitive = node.left_node.visit(self)
        if left_primitive.value.is_a?(Primitive::Int) || left_primitive.value.is_a?(Primitive::Float) 
            raise "#{node.left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if right_primitive.value.is_a?(Primitive::Int) || right_primitive.value.is_a?(Primitive::Float)
            raise "#{node.right_primitive.value} is not a float or integer"
        end

        Primitive::Int.new(left_primitive.value / right_primitive.value)
    end

    def visit_mod(node)
        left_primitive = node.left_node.visit(self)
        if left_primitive.value.is_a?(Primitive::Int) || left_primitive.value.is_a?(Primitive::Float) 
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if right_primitive.value.is_a?(Primitive::Int) || right_primitive.value.is_a?(Primitive::Float)
            raise "#{right_primitive.value} is not a float or integer"
        end

        Primitive::Int.new(left_primitive.value % right_primitive.value)
    end

    def visit_exp(node)
        left_primitive = node.left_node.visit(self)
        if left_primitive.value.is_a?(Primitive::Int) || left_primitive.value.is_a?(Primitive::Float) 
            raise "#{left_primitive.value} is not a float or integer"
        end

        right_primitive = node.right_node.visit(self)
        if right_primitive.value.is_a?(Primitive::Int) || right_primitive.value.is_a?(Primitive::Float)
            raise "#{right_primitive.value} is not a float or integer"
        end

        Primitive::Int.new(left_primitive.value ** right_primitive.value)
    end

    def visit_neg(node)
        primitive = node.visit(self)
        if primitive.value.is_a?(Primitive::Int) || primitive.value.is_a?(Primitive::Float) 
            raise "#{primitive.value} is not a float or integer"
        end

        Primitive::Int.new(-primitive.value)
    end
    
end