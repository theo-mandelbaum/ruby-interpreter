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
      start_index = @position
      current_char = @text[@position]

      case current_char
      when ' ', "\t", "\n", "\r"
        @position += 1
        next

      # Arithmetic
      when '+'
        capture
        tokens << Misc::Token.new(:plus, '+', start_index, @position - 1)

      when '-'
        capture
        tokens << Misc::Token.new(:minus, '-', start_index, @position - 1)

      when '*'
        if @text[@position + 1] == '*'
          capture; capture
          tokens << Misc::Token.new(:exponent, '**', start_index, @position - 1)
        else
          capture
          tokens << Misc::Token.new(:multiply, '*', start_index, @position - 1)
        end

      when '/'
        capture
        tokens << Misc::Token.new(:divide, '/', start_index, @position - 1)

      when '%'
        capture
        tokens << Misc::Token.new(:modulo, '%', start_index, @position - 1)

      # Relational
      when '<'
        capture
        if @text[@position] == '='
          capture
          tokens << Misc::Token.new(:less_equal, '<=', start_index, @position - 1)
        elsif @text[@position] == '<'
          capture
          tokens << Misc::Token.new(:left_shift, '<<', start_index, @position - 1)
        else
          tokens << Misc::Token.new(:less_than, '<', start_index, @position - 1)
        end

      when '>'
        capture
        if @text[@position] == '='
          capture
          tokens << Misc::Token.new(:greater_equal, '>=', start_index, @position - 1)
        elsif @text[@position] == '>'
          capture
          tokens << Misc::Token.new(:right_shift, '>>', start_index, @position - 1)
        else
          tokens << Misc::Token.new(:greater_than, '>', start_index, @position - 1)
        end

      when '='
        capture
        if @text[@position] == '='
          capture
          tokens << Misc::Token.new(:equal_equal, '==', start_index, @position - 1)
        else
          tokens << Misc::Token.new(:assign, '=', start_index, @position - 1)
        end

      when '!'
        capture
        if @text[@position] == '='
          capture
          tokens << Misc::Token.new(:not_equal, '!=', start_index, @position - 1)
        else
          tokens << Misc::Token.new(:logical_not, '!', start_index, @position - 1)
        end

      # Logical / Bitwise
      when '&'
        capture
        if @text[@position] == '&'
          capture
          tokens << Misc::Token.new(:logical_and, '&&', start_index, @position - 1)
        else
          tokens << Misc::Token.new(:bitwise_and, '&', start_index, @position - 1)
        end

      when '|'
        capture
        if @text[@position] == '|'
          capture
          tokens << Misc::Token.new(:logical_or, '||', start_index, @position - 1)
        else
          tokens << Misc::Token.new(:bitwise_or, '|', start_index, @position - 1)
        end

      when '^'
        capture
        tokens << Misc::Token.new(:bitwise_xor, '^', start_index, @position - 1)

      when '~'
        capture
        tokens << Misc::Token.new(:bitwise_not, '~', start_index, @position - 1)

      # Grouping
      when '('
        capture
        tokens << Misc::Token.new(:lparen, '(', start_index, @position - 1)

      when ')'
        capture
        tokens << Misc::Token.new(:rparen, ')', start_index, @position - 1)

      when '{'
        capture
        tokens << Misc::Token.new(:lbrace, '{', start_index, @position - 1)

      when '}'
        capture
        tokens << Misc::Token.new(:rbrace, '}', start_index, @position - 1)

      when ';'
        capture
        tokens << Misc::Token.new(:semicolon, ';', start_index, @position - 1)

      when ','
        capture
        tokens << Misc::Token.new(:comma, ',', start_index, @position - 1)

      # Literals
      else
        if has_digit
          while has_digit || @text[@position] == '.'
            capture
          end
          value = @captured
          type = value.include?('.') ? :float : :integer
          tokens << Misc::Token.new(type, value, start_index, @position - 1)

        elsif current_char =~ /[A-Za-z_]/
          while @text[@position] =~ /[A-Za-z0-9_]/
            capture
          end
          value = @captured

          type = case value
                 when 'true', 'false' then :bool
                 when 'null' then :null
                 when 'print' then :print
                 else :identifier
                 end
          tokens << Misc::Token.new(type, value, start_index, @position - 1)

        elsif current_char == '"'
          capture
          while @position < @text.length && @text[@position] != '"'
            capture
          end
          capture if @text[@position] == '"'
          str_value = @captured[1..-2]
          tokens << Misc::Token.new(:string, str_value, start_index, @position - 1)

        else
          capture
          tokens << Misc::Token.new(:unknown, @captured, start_index, @position - 1)
        end
      end

      @captured = ''
    end

    tokens
  end

  def has(char)
    @text[@position] == char
  end

  def has_digit
    @text[@position] =~ /\d/
  end

  def capture
    @captured << @text[@position]
    @position += 1
  end

  def emit_token(token)
    # Not sure what to do here
  end
end
