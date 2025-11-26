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
        "print #{node.node.visit(self)};"
    end

    def visit_return(node)
        "return #{node.node.visit(self)};"
    end

    def visit_assign_st(node)
        "#{node.left_node.visit(self)} = #{node.right_node.visit(self)};"
    end

    def visit_block(node)
        "#{node.node.visit(self)}"
    end

    def visit_cond_if(node, indent = 0)
        ind = "  " * indent

        # get the if condition and body
        condition_code = node.condition.visit(self)
        then_code = node.then_body.visit(self)
        then_code = then_code.lines.map { |line| "  " * (indent + 1) + line }.join

        # get all the elsif blocks
        elsif_code = node.elsif_nodes.map do |elsif_node|
            cond = elsif_node.condition.visit(self)
            body = elsif_node.body.visit(self)
            body = body.lines.map { |line| "  " * (indent + 1) + line }.join
            "#{ind}elsif (#{cond}) {\n#{body}\n#{ind}}"
        end.join("\n")

        # get the else block code
        else_code = ""
        if node.else_node
            else_body = node.else_node.body.visit(self)
            else_body = else_body.lines.map { |line| "  " * (indent + 1) + line }.join
            else_code = "#{ind}else {\n#{else_body}\n#{ind}}"
        end

        # combine all the parts
        code = "#{ind}if (#{condition_code}) {\n#{then_code}\n#{ind}}"
        code += "\n#{elsif_code}" unless elsif_code.empty?
        code += "\n#{else_code}" unless else_code.empty?

        code
    end

    def visit_cond_elsif(node)
    end

    def visit_cond_else(node)
        node.body.visit(self)
    end

<<<<<<< HEAD
    def visit_while(node, indent = 0)
        ind = " " * indent
=======
    def visit_while(node, indent)
        ind = "  " * indent
>>>>>>> 1e1189813a097e5b572fb206e0f72851fcd290f7

        # Get the while condition and body
        condition_code = node.condition.visit(self)
        body_code = node.body.visit(self)
        body_code = body_code.lines.map { |line| "  " * (indent + 1) + line }.join

        code = "#{ind}while #{condition_code} {\n#{body_code}"
        code += "\n#{ind}}"

        code
    end

<<<<<<< HEAD
    def visit_for_each(node, indent = 0)
        ind = " " * indent
        start_code = node.start_expr.visit(self)
        end_code = node.end_expr.visit(self)

        body_result = node.body.visit(self)
        body_lines = body_result.lines.map { |line| "  " * (indent + 2) + line }.join

        "#{ind}for (int #{node.var_name} = #{start_code}; #{node.var_name} <= #{end_code}; #{node.var_name}++) {\n#{body_lines}\n#{ind}}"
=======
    def visit_fn_def(node, indent)
        ind = "  " * indent

        name = node.name
        params = node.parameters
        param_string = node.parameters.map { |param| param.visit(self) }.join(", ")
        body_code = node.body.visit(self)
        body_code = body_code.lines.map { |line| "  " * (indent + 1) + line }.join

        code = "#{ind}function #{name}(#{param_string}) {\n#{body_code}"
        code += "\n#{ind}}"

        code
    end

    def visit_fn_call(node)
        args_str = node.parameters.map { |param| param.visit(self) }.join(", ")
         "#{node.name}(#{args_str});"
>>>>>>> 1e1189813a097e5b572fb206e0f72851fcd290f7
    end
end