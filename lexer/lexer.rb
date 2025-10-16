require_relative '../abstractions.rb'
require_relative '../evaluator.rb'

class Lexer

    def initialize(text)
        @text = text
        @position = 0
        @tokens = []
        @captured = ''
    end

    def lexer
        @position = 0
        tokens = []
        while @position < @text.length
            # Set start index for token
            start_index = @position
            # Example: check for forward slash
            if has('/')
                capture
                end_index = @position - 1
                # tokens << Misc::Token.new(:forward_slash, '/', start_index, end_index)
                # emit_token(tokens.last)
            # Example: check for plus
            elsif has('+')
                capture
                end_index = @position - 1
                # tokens << Misc::Token.new(:plus, '+', start_index, end_index)
                # emit_token(tokens.last)
            # Example: check for digit
            elsif has_digit
                while has_digit
                    capture
                end
                end_index = @position - 1
                # tokens << Misc::Token.new(:integer, @captured, start_index, end_index)
                # emit_token(tokens.last)
            else
                # Handle other cases or advance position
                @position += 1
            end
            # Reset captured text for next token
            @captured = ''
        end
        tokens
    end

    def has(char)
        # Returns true if the next character matches 'char'
        @text[@position] == char
    end

    def has_digit
        # Returns true if the next character is a digit
        @text[@position] =~ /\d/
    end

    def capture
        # Captures the current character and advances position
        @captured << @text[@position]
        @position += 1
    end

    def emit_token(token)
    end
end