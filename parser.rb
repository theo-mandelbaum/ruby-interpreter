require_relative '../abstractions.rb'
require_relative '../evaluator.rb'

class Parser

    def initialize(tokens)
        @tokens = tokens
        @position = 0
    end

    # entry point, starts parsing from <program> or <expr>
    def parse()
    end

    # checks if the current token is of a given type
    def has(type)
        token = current_token()
        token.type == type
    end

    # moves to the next token
    def advance()
        token = current_token()
        if @position < @tokens.length
            @position += 1
        end
        return token
    end

    # checks the current token for a specific type
    def expect(type)
    end

    # returns the current token
    def current_token()
        @tokens[@position]
    end

    # throws an error
    def error(message)
    end

    # each nonterminal from the grammar needs a method
    def parse_program()
        return parse_block()
    end

    def parse_block()
    end

    def parse_stmt()
    end

    def parse_print()
    end

    def parse_assign()
    end

    def parse_expr()
        return parse_level0()
    end

    def parse_level0()
        left = parse_level1()
        while has(:logical_or)
            operator = current_token()
            advance()
            right = parse_level1()
            left = Logical::Or.new(left, right)
        end

        return left
    end

    def parse_level1()
        left = parse_level2()
        while has(:logical_and)
            operator = current_token()
            advance()
            right = parse_level2()
            left = Logical::And.new(left, right)
        end

        return left
    end

    def parse_level2()
        left = parse_level3()
        while has(:bitwise_or) || has(:bitwise_and) || has(:bitwise_xor)
            operator = current_token()
            advance()
            right = parse_level3()
            case operator.type()
            when :bitwise_and
                left = Bitwise::And.new(left, right)
            when :bitwise_or
                left = Bitwise::Or.new(left, right)
            when :bitwise_xor
                left = Bitwise::Xor.new(left, right)
            end
        end

        return left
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
                left = Greater_than.new(left, right)
            when :greater_equal
                left = Greater_than_or_equal.new(left, right)
            when :less_than
                left = Less_than.new(left, right)
            when :less_equal
                left = Less_than_or_equal.new(left, right)
            when :not_equal
                left = Not_equals.new(left, right)
            when :equal_equal
                left = Equals.new(left, right)
            end
        end

        return left
    end

    def parse_level4()
        left = parse_level5()
        while has(:plus) || has(:minus) || has(:right_shift) || has(:left_shift)
            operator = current_token()
            advance()
            right = parse_level5()
            case operator.type()
            when :plus
                left = Add.new(left, right)
            when :minus
                left = Subtract.new(left, right)
            when :right_shift
                left = Right_shift.new(left, right)
            when :left_shift
                left = Left_shift.new(left, right)
            end
        end

        return left
    end

    def parse_level5()
        left = parse_level6()
        while has(:multiply) || has(:divide) || has(:exponent) || has(:modulo)
            operator = current_token()
            advance()
            right = parse_level6()
            case operator.type()
            when :multiply
                left = Multiply.new(left, right)
            when :divide
                left = Divide.new(left, right)
            when :exponent
                left = Exponent.new(left, right)
            when :Modulo
                left = Modulo.new(left, right)
            end
        end

        return left
    end

    def parse_level6()
        left = parse_levelN()
        while has(:neg) || has(:logical_not) || has(:bitwise_not)
            operator = current_token()
            advance()
            case operator.type()
            when :neg
                left = Negation.new(left)
            when :minus
                left = Logical::Not.new(left)
            when :right_shift
                left = Bitwise::Not.new(left)
            end
        end

        return left
    end

    def parse_levelN()
        left = parse_int()
        while has(:neg) || has(:logical_not) || has(:bitwise_not)
            operator = current_token()
            advance()
            case operator.type()
            when :neg
                left = Negation.new(left)
            when :minus
                left = Logical::Not.new(left)
            when :right_shift
                left = Bitwise::Not.new(left)
            end
        end

        return left
    end

    def parse_int()
    end

    def parse_float()
    end

    def parse_bool()
    end

    def parse_string()
    end

    def parse_identifier()
    end

end