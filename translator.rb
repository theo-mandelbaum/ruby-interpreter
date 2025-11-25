class Translator
    def visit_int(node)
        "#{node.value}"
    end

    def visit_float(node)
        "#{node.value}"
    end

    def visit_bool(node)
        "#{node.value}"
    end

    def visit_string(node)
        "#{node.value}"
    end

    def visit_null(node)
        "null"
    end

    def visit_add(node)
        "#{node.left_node.visit(self)} + #{node.right_node.visit(self)}"
    end

    def visit_subtract(node)
        "#{node.left_node.visit(self)} - #{node.right_node.visit(self)}"
    end

    def visit_multiply(node)
        "#{node.left_node.visit(self)} * #{node.right_node.visit(self)}"
    end

    def visit_divide(node)
        "#{node.left_node.visit(self)} / #{node.right_node.visit(self)}"
    end

    def visit_mod(node)
        "#{node.left_node.visit(self)} % #{node.right_node.visit(self)}"
    end

    def visit_exp(node)
        "#{node.left_node.visit(self)} ** #{node.right_node.visit(self)}"
    end

    def visit_neg(node)
        "-#{node.node.visit(self)}"
    end

    def visit_log_and(node)
        "#{node.left_node.visit(self)} && #{node.right_node.visit(self)}"
    end

    def visit_log_or(node)
        "#{node.left_node.visit(self)} || #{node.right_node.visit(self)}"
    end

    def visit_log_not(node)
        "!#{node.node.visit(self)}"
    end

    def visit_bit_and(node)
        "#{node.left_node.visit(self)} & #{node.right_node.visit(self)}"
    end

    def visit_bit_or(node)
        "#{node.left_node.visit(self)} | #{node.right_node.visit(self)}"
    end

    def visit_xor(node)
        "#{node.left_node.visit(self)} ^ #{node.right_node.visit(self)}"
    end

    def visit_bit_not(node)
        "~#{node.node.visit(self)}"
    end

    def visit_left_shift(node)
        "#{node.left_node.visit(self)} << #{node.right_node.visit(self)}"
    end

    def visit_right_shift(node)
        "#{node.left_node.visit(self)} >> #{node.right_node.visit(self)}"
    end

    def visit_eql(node)
        "#{node.left_node.visit(self)} == #{node.right_node.visit(self)}"
    end

    def visit_not_eql(node)
        "#{node.left_node.visit(self)} != #{node.right_node.visit(self)}"
    end

    def visit_less_than(node)
        "#{node.left_node.visit(self)} < #{node.right_node.visit(self)}"
    end

    def visit_less_than_eql(node)
        "#{node.left_node.visit(self)} <= #{node.right_node.visit(self)}"
    end

    def visit_great_than(node)
        "#{node.left_node.visit(self)} > #{node.right_node.visit(self)}"
    end

    def visit_great_than_eql(node)
        "#{node.left_node.visit(self)} >= #{node.right_node.visit(self)}"
    end

    def visit_float_to_int(node)
        "int(#{node.node.visit(self)})"
    end

    def visit_int_to_float(node)
        "float(#{node.node.visit(self)})"
    end

    def visit_var_ref(node)
        "#{node.node.visit(self)}"
    end

    def visit_print(node)
        "print #{node.node.visit(self)}"
    end

    def visit_return(node)
        "return #{node.node.visit(self)}"
    end

    def visit_assign_st(node)
        "#{node.left_node.visit(self)} = #{node.right_node.visit(self)}"
    end

    def visit_block(node)
        "#{node.node.visit(self)}"
    end
end