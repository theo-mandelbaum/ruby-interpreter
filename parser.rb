require 'debug'
require_relative 'abstractions'
require_relative 'evaluator'

class Parser

    def initialize(tokens)
        @tokens = tokens
        @position = 0
    end

    # entry point, starts parsing from <program> or <expr>
    def parse()
        parse_program()
    end

    # checks if the current token is of a given type
    def has(type)
        token = current_token()
        token && token.type == type
    end

    # moves to the next token
    def advance()
        token = current_token()
        if @position < @tokens.length
            @position += 1
        end
        token
    end

    # checks the current token for a specific type
    def expect(type)
        token = current_token()
        if token.nil?
            error("Expected #{type}, but reached end of input")
        elsif token.type != type
            error("Expected #{type}, got #{token.type}")
        end
        advance()
    end

    # returns the current token
    def current_token()
        @tokens[@position]
    end

    # throws an error
    def error(message)
        raise "Error at position #{@position}: #{message}"
    end

    # each nonterminal from the grammar needs a method
    def parse_program()
        stmts = []
        if has(:lbrace)
            return parse_block()
        else
            while @position < @tokens.length
                stmts << parse_stmt()
            end

            if stmts.empty?
                Misc::Block.new([], 0, 0)
            else
                Misc::Block.new(stmts, stmts[0].start_idx, stmts[-1].end_idx)
            end
        end
    end

    def parse_block()
        expect(:lbrace)
        stmts = []
        while !has(:rbrace) && @position < @tokens.length
            stmts << parse_stmt()
        end
        expect(:rbrace)

        if stmts.empty?
            Misc::Block.new([], 0, 0)
        else
            Misc::Block.new(stmts, stmts[0].start_idx - 2, stmts[-1].end_idx + 2)
        end
    end

    def parse_stmt()
        token = current_token()

        if token.type == :lbrace
            return parse_block()
        end

        case token.type
        when :print
            node = parse_print()
        when :identifier
            if @tokens[@position + 1]&.type == :assign
                node = parse_assign()
            else
                node = parse_identifier()
            end
        when :return
            node = parse_return()
        when :cond_if
            node = parse_if_stmt()
        when :while
            node = parse_while()
        when :for_each
            node = parse_for_each()
        when :fn_def
            node = parse_fn_def()
        else
            node = parse_expr()
        end

        expect(:semicolon) unless [:fn_def, :while, :cond_if, :lbrace, :for_each].include?(token.type)
        node
    end

    def parse_fn_def()
        token = current_token()
        start_i = token.start_idx
        advance()

        # AI is adding crazy features that are going to prevent you from understanding
        # your own code. What's the allow_call for?
        name = parse_identifier(allow_call: false)
        expect(:lparen)
        params = []
        if has(:identifier)
            params << parse_identifier(allow_call: false)
            while has(:comma)
                params << parse_identifier(allow_call: false)
            end
        end
        expect(:rparen)
        body = parse_block()

        end_i = body.end_idx

        Function::Definition.new(name, body, params, start_i, end_i)
    end

    def parse_print()
        advance()
        expr = parse_expr()
        Misc::Print.new(expr, expr.start_idx - 6, expr.end_idx + 1)
    end

    def parse_return()
        token = current_token()
        start_i = token.start_idx
        advance()

        expr = nil
        if !has(:semicolon)
            expr = parse_expr()
        end

        end_i = expr ? expr.end_idx : start_i
        Misc::Return.new(expr, start_i, end_i)
    end

    def parse_if_stmt()
        token = current_token()
        start_i = token.start_idx
        advance()

        # parse the condition expression
        condition = parse_expr()
        then_body = has(:lbrace) ? parse_block() : parse_stmt()

        # Supporting else-if adds unnecessary complexity. If-else works great. If you are
        # going to add else-if, don't introduce an unnecessary node type that duplicates
        # your existing types.
        # parse 0 or more elsif instances
        elsif_nodes = []
        while has(:cond_elsif)
            elsif_token = current_token()
            advance()
            elsif_condition = parse_expr()
            elsif_body = has(:lbrace) ? parse_block() : parse_stmt()
            elsif_nodes << Conditional::Elsif.new(elsif_condition, elsif_body, elsif_token.start_idx, elsif_body.end_idx)
        end

        # parse the option else stmt
        else_node = nil
        if has(:cond_else)
            else_token = current_token()
            advance()
            else_body = has(:lbrace) ? parse_block() : parse_stmt()
            else_node = Conditional::Else.new(else_body, else_token.start_idx, else_body.end_idx)
        end

        Conditional::If.new(
            condition,
            then_body,
            elsif_nodes,
            else_node,
            start_i,
            (else_node || (elsif_nodes.empty? ? then_body : elsif_nodes[-1])).end_idx
        )
    end

    def parse_elsif_stmt()
        token = current_token()
        start_i = token.start_idx
        advance()

        # parse the condition and body
        condition = parse_expr()
        body = has(:lbrace) ? parse_block() : parse_stmt()

        Conditional::Elsif.new(condition, body, start_i, body.end_idx)
    end

    def parse_else_stmt()
        token = current_token()
        start_i = token.start_idx
        advance()

        body = has(:lbrace) ? parse_block() : parse_stmt()
        Conditional::Else.new(body, start_i, body.end_idx)
    end

    def parse_while()
        token = current_token()
        start_i = token.start_idx
        advance()

        condition = parse_expr()
        body = has(:lbrace) ? parse_block() : parse_stmt()

        end_i = body.end_idx

        Loop::While.new(condition, body, start_i, end_i)
    end

    def parse_for_each()
        token = current_token()
        start_i = token.start_idx
        advance()

        expect(:lparen)

        # This should not be parsed as an assignment. Just get the variable name and
        # assert an equals sign.
        init = parse_assign()
        var_name = if init.left_node.node.is_a?(Primitive::String)
               init.left_node.node
           else
               Primitive::String.new(init.left_node.node, init.left_node.start_idx, init.left_node.end_idx)
           end
        start_val = init.right_node
        expect(:semicolon)

        # Why is this required?
        condition = parse_expr()
        if condition.is_a?(Relational::Less_than_or_equal) || condition.is_a?(Relational::Less_than)
            end_val = condition.right_node
        else
            error("Unsupported loop condition: must be i < end or i <= end")
        end

        expect(:semicolon)

        # Why are you skipping over tokens? Junk should cause a syntax error.
        advance() until has(:rparen)

        expect(:rparen)

        body = has(:lbrace) ? parse_block() : parse_stmt()

        Loop::ForEach.new(var_name, start_val, end_val, body, start_i, body.end_idx)
    end

    def parse_assign()
        token = current_token()
        name = token.src
        advance()
        expect(:assign)
        expr = parse_expr()
        Misc::Assign_state.new(
            Misc::Var_reference.new(Primitive::String.new(name, token.start_idx, token.end_idx), token.start_idx, token.end_idx),
            expr,
            token.start_idx,
            expr.end_idx
        )
    end

    def parse_expr()
        parse_level0()
    end

    def parse_level0()
        left = parse_level1()
        while has(:logical_or)
            advance()
            right = parse_level1()
            left = Logical::Or.new(left, right, left.start_idx, right.end_idx)
        end

        left
    end

    def parse_level1()
        left = parse_level2()
        while has(:logical_and)
            advance()
            right = parse_level2()
            left = Logical::And.new(left, right, left.start_idx, right.end_idx)
        end

        left
    end

    def parse_level2()
        left = parse_level3()
        while has(:bitwise_or) || has(:bitwise_and) || has(:bitwise_xor)
            operator = current_token()
            advance()
            right = parse_level3()
            case operator.type()
            when :bitwise_and
                left = Bitwise::And.new(left, right, left.start_idx, right.end_idx)
            when :bitwise_or
                left = Bitwise::Or.new(left, right, left.start_idx, right.end_idx)
            when :bitwise_xor
                left = Bitwise::Xor.new(left, right, left.start_idx, right.end_idx)
            end
        end

        left
    end

    def parse_level3()
        left = parse_level4()
        while has(:greater_than) || has(:greater_equal) ||
            has(:less_than) || has(:less_equal) || has(:not_equal) || has(:equal_equal)
            operator = current_token()
            advance()
            right = parse_level4()
            case operator.type()
            when :greater_than
                left = Relational::Greater_than.new(left, right, left.start_idx, right.end_idx)
            when :greater_equal
                left = Relational::Greater_than_or_equal.new(left, right, left.start_idx, right.end_idx)
            when :less_than
                left = Relational::Less_than.new(left, right, left.start_idx, right.end_idx)
            when :less_equal
                left = Relational::Less_than_or_equal.new(left, right, left.start_idx, right.end_idx)
            when :not_equal
                left = Relational::Not_equals.new(left, right, left.start_idx, right.end_idx)
            when :equal_equal
                left = Relational::Equals.new(left, right, left.start_idx, right.end_idx)
            end
        end

        left
    end

    def parse_level4()
        left = parse_level5()
        while has(:plus) || has(:minus) || has(:right_shift) || has(:left_shift)
            operator = current_token()
            advance()
            right = parse_level5()
            case operator.type()
            when :plus
                left = Operation::Add.new(left, right, left.start_idx, right.end_idx)
            when :minus
                left = Operation::Subtract.new(left, right, left.start_idx, right.end_idx)
            when :right_shift
                left = Bitwise::Right_shift.new(left, right, left.start_idx, right.end_idx)
            when :left_shift
                left = Bitwise::Left_shift.new(left, right, left.start_idx, right.end_idx)
            end
        end

        left
    end

    def parse_level5()
        left = parse_level6()
        while has(:multiply) || has(:divide) || has(:modulo)
            operator = current_token()
            advance()
            right = parse_level6()
            case operator.type()
            when :multiply
                left = Operation::Multiply.new(left, right, left.start_idx, right.end_idx)
            when :divide
                left = Operation::Divide.new(left, right, left.start_idx, right.end_idx)
            when :modulo
                left = Operation::Modulo.new(left, right, left.start_idx, right.end_idx)
            end
        end
        left
    end

    def parse_level6()
        if has(:minus) || has(:logical_not) || has(:bitwise_not)
            operator = current_token()
            advance()
            expr = parse_level6
            return case operator.type()
                when :minus then Operation::Negation.new(expr, operator.start_idx, expr.end_idx)
                when :logical_not then Logical::Not.new(expr, operator.start_idx, expr.end_idx)
                when :bitwise_not then Bitwise::Not.new(expr, operator.start_idx, expr.end_idx)
            end
        end

        left = parse_levelN

        # Added right associative handling for exponent in level6
        # This way, it takes higher precedence than level5
        if has(:exponent)
            advance()
            right = parse_level6()
            return Operation::Exponent.new(left, right, left.start_idx, right.end_idx)
        end

        left
    end

    def parse_levelN()
        token = current_token()
        expr = case token.type
        when :int
            parse_int()
        when :float
            parse_float()
        when :bool
            parse_bool()
        when :string
            parse_string()
        when :identifier
            parse_identifier()
        when :null
            parse_null()
        when :lparen
            advance()
            inner_expr = parse_expr()
            expect(:rparen)
            inner_expr
        else
            error("Unexpected token #{token.type}")
        end

        # Handle ++ increment and -- decrement
        while has(:increment) || has(:decrement)
            op_token = current_token()
            advance()
            expr = case op_token.type
                when :increment then Operation::Increment.new(expr, expr.start_idx, op_token.end_idx)
                when :decrement then Operation::Decrement.new(expr, expr.start_idx, op_token.end_idx)
                end
        end

        expr
    end

    def parse_int()
        token = current_token()
        if token.type != :int
            error("Expected integer")
        end
        advance()
        Primitive::Int.new(token.src.to_i, token.start_idx, token.end_idx)
    end

    def parse_float()
        token = current_token()
        if token.type != :float
            error("Expected float")
        end
        advance()
        Primitive::Float.new(token.src.to_f, token.start_idx, token.end_idx)
    end

    def parse_bool()
        token = current_token()
        if token.type != :bool
            error("Expected boolean")
        end
        advance()
        Primitive::Bool.new(token.src == "true", token.start_idx, token.end_idx)
    end

    def parse_string()
        token = current_token()
        if token.type != :string
            error("Expected string")
        end
        advance()
        Primitive::String.new(token.src, token.start_idx, token.end_idx)
    end

    def parse_identifier(allow_call: true)
        token = current_token()
        if token.type != :identifier
            error("Expected identifier")
        end
        advance()
        var_name = token.src
        start_i = token.start_idx

        # Ensuring the legality of calls is not the parser's job.
        if allow_call && has(:lparen)
            advance()
            args = []
            unless has(:rparen)
                args << parse_expr()
                while has(:comma)
                    advance()
                    args << parse_expr()
                end
            end
            expect(:rparen)
            end_i = @tokens[@position - 1].end_idx
            Function::Call.new(var_name, args, start_i, end_i)
        else
            Misc::Var_reference.new(Primitive::String.new(var_name, start_i, token.end_idx), start_i, token.end_idx)
        end
    end


    def parse_null()
        token = current_token()
        if token.type != :null
            error("Expected null")
        end
        advance()
        Primitive::Null.new(nil, token.start_idx, token.end_idx)
    end

end
