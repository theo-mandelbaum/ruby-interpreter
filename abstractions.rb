Primitive
    class Int
        attr_accessor :value

        def initialize(value)
            @value = value
        end
    end

    class Float
        attr_accessor :value

        def initialize(value)
            @value = value
        end
    end

    class Bool
        attr_accessor :value

        def initialize(value)
            @value = value
        end
    end

    class String
        attr_accessor :value

        def initialize(value)
            @value = value
        end
    end


    class Null
        attr_accessor :value

        def initialize(value)
            @value = value
        end
    end
end

Operation
    class Add
        attr_accessor :left_node, :right_node

        def initialize(left_node, right_node)
            @left_node = left_node
            @right_node = right_node
        end

        def visit(visitor)
            visitor.visit_add(self)
        end
    end

    class Subtract
        attr_accessor :left_node, :right_node

        def initialize(left_node, right_node)
            @left_node = left_node
            @right_node = right_node
        end

        def visit(visitor)
            visitor.visit_add(self)
        end
    end
end

# Class Fraction
#     def initialize(top, bottom)
#         @top = top
#         @bottom = bottom
#     end

#     def visit(visitor)
#         visitor.visit_fraction()
#     end
# end