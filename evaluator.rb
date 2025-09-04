class Evaluator
    def visit_int(node)
        node
    end

    def visit_float(node)
        node
    end

    def visit_add(node)
        left_primitive = node.left_node.visit(self)
        right_primitive = node.right_node.visit(self)

        
    end


end