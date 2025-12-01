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
        if @text[@position + 1] == '+'
                start_index = @position
                capture
                capture
                tokens << create_token(:increment, '++', start_index)
            else
                capture
                tokens << create_token(:plus, '+', @position - 1)
            end

      when '-'
        if @text[@position + 1] == '-'
                start_index = @position
                capture
                capture
                tokens << create_token(:decrement, '--', start_index)
            else
                capture
                tokens << create_token(:minus, '-', @position - 1)
            end

      when '*'
        capture
        if @text[@position] == '*'
          capture
          tokens << create_token(:exponent, '**', start_index)
        else
          tokens << create_token(:multiply, '*', start_index)
        end

      when '/'
        capture
        tokens << create_token(:divide, '/', start_index)

      when '%'
        capture
        tokens << create_token(:modulo, '%', start_index)

      # Relational
      when '<'
        capture
        if @text[@position] == '='
          capture
          tokens << create_token(:less_equal, '<=', start_index)
        elsif @text[@position] == '<'
          capture
          tokens << create_token(:left_shift, '<<', start_index)
        else
          tokens << create_token(:less_than, '<', start_index)
        end

      when '>'
        capture
        if @text[@position] == '='
          capture
          tokens << create_token(:greater_equal, '>=', start_index)
        elsif @text[@position] == '>'
          capture
          tokens << create_token(:right_shift, '>>', start_index)
        else
          tokens << create_token(:greater_than, '>', start_index)
        end

      when '='
        capture
        if @text[@position] == '='
          capture
          tokens << create_token(:equal_equal, '==', start_index)
        else
          tokens << create_token(:assign, '=', start_index)
        end

      when '!'
        capture
        if @text[@position] == '='
          capture
          tokens << create_token(:not_equal, '!=', start_index)
        else
          tokens << create_token(:logical_not, '!', start_index)
        end

      # Logical / Bitwise
      when '&'
        capture
        if @text[@position] == '&'
          capture
          tokens << create_token(:logical_and, '&&', start_index)
        else
          tokens << create_token(:bitwise_and, '&', start_index)
        end

      when '|'
        capture
        if @text[@position] == '|'
          capture
          tokens << create_token(:logical_or, '||', start_index)
        else
          tokens << create_token(:bitwise_or, '|', start_index)
        end

      when '^'
        capture
        tokens << create_token(:bitwise_xor, '^', start_index)

      when '~'
        capture
        tokens << create_token(:bitwise_not, '~', start_index)

      # Grouping
      when '('
        capture
        tokens << create_token(:lparen, '(', start_index)

      when ')'
        capture
        tokens << create_token(:rparen, ')', start_index)

      when '{'
        capture
        tokens << create_token(:lbrace, '{', start_index)

      when '}'
        capture
        tokens << create_token(:rbrace, '}', start_index)

      when ';'
        capture
        tokens << create_token(:semicolon, ';', start_index)

      when ','
        capture
        tokens << create_token(:comma, ',', start_index)

      # Literals
      else
        if has_digit
          dot_count = 0
          while (@position < @text.length) && (has_digit || @text[@position] == '.')
            if @text[@position] == '.'
              dot_count += 1
              capture
              if dot_count > 1
                raise "LexerError: invalid numeric literal starting at #{start_index} (multiple dots)"
              end
            else
              capture
            end
          end
          value = @captured
          type = value.include?('.') ? :float : :int
          tokens << create_token(type, value, start_index)

        elsif current_char =~ /[A-Za-z_]/
          while @text[@position] =~ /[A-Za-z0-9_]/
            capture
          end
          value = @captured

          type = case value
                 when 'true', 'false' then :bool
                 when 'null' then :null
                 when 'print' then :print
                 when 'return' then :return
                 when 'if' then :cond_if
                 when 'elsif' then :cond_elsif
                 when 'else' then :cond_else
                 when 'while' then :while
                 when 'for' then :for_each
                 when 'in' then :in
                 when 'function' then :fn_def
                 else :identifier
                 end
          tokens << create_token(type, value, start_index)

        elsif current_char == '"'
          capture
          while @position < @text.length && @text[@position] != '"'
            if @text[@position] == '\\'
              capture
              capture
            else
              capture
            end
          end
          if @position >= @text.length
            raise "LexerError: unterminated string starting at #{start_index}"
          end
          capture
          str_value = @captured[1..-2]
          tokens << create_token(:string, str_value, start_index)

        else
          capture
          tokens << create_token(:unknown, @captured, start_index)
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

  def create_token(type, src, start_index)
    Tokenization::Token.new(type, src, start_index, @position - 1)
  end

  def emit_token(token)
    # Not sure what to do here
  end
end
