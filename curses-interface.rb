require 'curses'
require 'debug'
require_relative 'parser'
require_relative 'evaluator'
require_relative 'lexer/lexer'


include Curses

# ------------ Functions to compute the expected answers ------------ #

# These should not be hardcoded. It's not much of an application if it only works with
# these five challenges.
def func1(a, b)
    if a > b
        a + 1.0
    else 
        a - 1.0
    end
end

def func2(a)
    def double(x)
        x * 2
    end
    double(a+1)
end

def func3()
    def pi()
        3.14159265359
    end
    pi()
end

def func4(a)
    sum = a
    (0..100).each do |i|
        sum = sum + i
    end
    sum
end

def func5(a)
    i = 1
    sum = a
    while i <= 100
        sum = sum + i
        i = i + 1
    end
    sum
end
# ---------------- #


# Initialize Curses
init_screen
start_color
curs_set(1)
cbreak
stdscr.keypad(true)

begin
    stdscr.clear
    # Draw a border around the whole screen
    stdscr.box('|', '-')

    # Take a file from the command line
    mystery_file = ARGV[0] || "No file provided"

    lines = []
    if File.exist?(mystery_file)
        match = mystery_file.match(/(\d)(?=\.txt$)/)
        if match
            which_fn = match[1].to_i
        else
            raise ArgumentError, "Filename does not contain a function number: #{mystery_file}"
        end
        lines = File.readlines(mystery_file).map(&:chomp)
    else
        raise ArgumentError, "File does not exist: #{mystery_file}"
    end

    # Draw a table of parameter return cases
    table_top = 2
    table_left = 2
    col_widths = case which_fn
    when 5
        [25, 10, 10]
    when 4
        [10, 12, 12]
    when 3
        [6, 15, 15]
    else
        [6, 6, 10, 10]
    end

    if which_fn < 2
        headers = ["a", "b", "expected", "actual"]
    else
        headers = ["a", "expected", "actual"]
    end

    example_cases = case which_fn
    when 1
        [[3.4, 4.0, func1(3.4, 4.0), "-"],
        [2.9, 9.2, func1(2.9, 9.2), "-"]]
    when 2
        [[2, func2(2), "-"], [5, func2(5), "-"]]
    when 3
        [["-", func3(), "-"],
        ["-", func3(), "-"]]
    when 4
        [[0, func4(0), "-"], [2, func4(2), "-"]]
    when 5
        [[3, func5(3), "-"],
        [5, func5(5), "-"]]
    else
        []
    end

    x = table_left
    headers.each_with_index do |h, i|
        stdscr.setpos(table_top, x)
        stdscr.addstr(h.center(col_widths[i]))
        x += col_widths[i]
    end

    draw_table = lambda do |cases|
        x = table_left
        headers.each_with_index do |h, i|
            stdscr.setpos(table_top, x)
            stdscr.addstr(h.center(col_widths[i]))
            x += col_widths[i]
        end

        cases.each_with_index do |row, i|
            x = table_left
            row.each_with_index do |cell, j|
                stdscr.setpos(table_top + i + 1, x)
                display_cell = cell.is_a?(Array) ? cell.inspect : cell.to_s
                stdscr.addstr(display_cell.center(col_widths[j]))
                x += col_widths[j]
            end
        end
        stdscr.refresh
    end

    draw_table.call(example_cases)

    # Code box area
    code_top = table_top + example_cases.size + 2
    code_height = lines.size + 1
    code_width = 90
    code_win = Window.new(code_height, code_width, code_top, 2)
    code_win.box('|', '-')
    code_win.setpos(0, 2)
    code_win.addstr("Enter your code here:")
    code_win.refresh

    # Output area
    output_top = code_top + code_height + 1
    output_height = 4
    output_win = Window.new(output_height, code_width, output_top, 2)
    output_win.box('|', '-')
    output_win.setpos(0, 2)
    output_win.addstr("Entered codes printed output / errors:")
    output_win.refresh

    # Input loop for multiple tries
    loop do
        # Get new params
        stdscr.setpos(1, 2)
        stdscr.clrtoeol
        if which_fn == 3
            stdscr.addstr("This code takes no arguments   [c] test a code input   [q] quit: ")
        else
            stdscr.addstr("[t] to test new arguments   [c] test a code input   [q] quit: ")
        end
        stdscr.refresh

        action = stdscr.getstr.chr.downcase

        case action
        when 't'
            stdscr.setpos(1, 2)
            stdscr.clrtoeol
            if which_fn < 2
                stdscr.addstr("Enter parameters (a, b): ")
            else
                stdscr.addstr("Enter parameter a: ")
            end
            stdscr.refresh
            input = stdscr.getstr

            case which_fn
            when 1
                a, b = input.split(" ").map(&:to_f)
            when 2
                a = input.to_i
            when 3
            when 4
                # Preserve integer inputs as Integer when possible, otherwise parse Float
                if input.include?('.')
                    a = input.to_f
                else
                    begin
                        a = Integer(input)
                    rescue
                        a = input.to_f
                    end
                end
            when 5
                a = input.to_i
            end

            if which_fn < 2
                example_cases << [a, b, "-", "-"].dup
            else
                example_cases << [a, "-", "-"]
            end
            draw_table.call(example_cases)

            stdscr.box('|', '-')
            draw_table.call(example_cases)
            stdscr.setpos(1, 2)
            stdscr.clrtoeol
            if which_fn < 2
                stdscr.addstr("Enter parameters (a, b) or 'q' to quit: ")
            else
                stdscr.addstr("Enter parameter a or q to quit: ")
            end
            stdscr.refresh

            # Recompute window positions
            code_top = table_top + example_cases.size + 2
            output_top = code_top + code_height + 1

            # Recreate windows
            code_win = Window.new(code_height, code_width, code_top, 2)
            code_win.box('|', '-')
            code_win.setpos(0, 2)
            code_win.addstr("Enter your code here:")
            code_win.refresh

            output_win = Window.new(output_height, code_width, output_top, 2)
            output_win.box('|', '-')
            output_win.setpos(0, 2)
            output_win.addstr("Entered codes printed output / errors:")
            output_win.refresh


            # calculate expected value
            case which_fn
            when 1
                expected = func1(a, b)
            when 2
                expected = func2(a)
            when 3
                expected = func3()
            when 4
                expected = func4(a)
            when 5
                expected = func5(a)
            else
                raise ArgumentError, "Invalid function selection: #{which_fn}"
            end

            latest_index = example_cases.length - 1
            example_cases[latest_index][-2] = expected
            draw_table.call(example_cases)
            output_win.refresh
        
        when 'c'
            # Get users code
            user_code = []
            lines.size.times do |i|
                code_win.setpos(i + 1, 1)
                code_win.clrtoeol
                code_win.refresh
                line = code_win.getstr
                user_code << line
            end

            # Lex and parse the code
            user_lexed = Lexer.new(user_code.join("\n"))
            user_tokens = user_lexed.lexer
            # puts "\n\n\n\n\n\n\n\n\n\n\n\\n\n\n\n"
            # user_tokens.each_with_index do |t, i|
            #     puts "#{i}: #{t.type} '#{t.src}'"
            # end
            user_parsed = Parser.new(user_tokens)
            user_ast = user_parsed.parse
            # puts user_ast

            mystery_code = lines[1..-1].join("\n")
            mystery_lexed = Lexer.new(mystery_code)
            mystery_tokens = mystery_lexed.lexer
            # puts "\n\n\n\n\n\n\n\n\n\n\n\\n\n\n\n"
            # user_tokens.each_with_index do |t, i|
            #     puts "#{i}: #{t.type} '#{t.src}'"
            # end
            mystery_parsed = Parser.new(mystery_tokens)
            mystery_ast = mystery_parsed.parse

            # set up runtime with the example_cases params
            runtime = Misc::Runtime.new
            latest_case = example_cases.last
            case which_fn
            when 1
                runtime.set_var("a", Primitive::Float.new(latest_case[0]))
                runtime.set_var("b", Primitive::Float.new(latest_case[1]))
            when 2
                runtime.set_var("a", Primitive::Int.new(latest_case[0]))
            when 3
                # no params
            when 4
                # If user provided an integer, keep it as Int; otherwise use Float
                val = latest_case[0]
                if val.is_a?(Integer)
                    runtime.set_var("a", Primitive::Int.new(val))
                else
                    runtime.set_var("a", Primitive::Float.new(val))
                end
            when 5
                runtime.set_var("a", Primitive::Int.new(latest_case[0]))
            end

            # evaluate the user_ast
            evaluator = Evaluator.new(runtime)
            actual_output = nil
            begin
                result = evaluator.evaluate(user_ast)
                if (result.is_a?(Primitive::Int) || result.is_a?(Primitive::Float) || result.is_a?(Primitive::Bool) || result.is_a?(Primitive::String))
                    actual_output = result.value
                elsif result.is_a?(Primitive::Null)
                    actual_output = nil
                else
                    result.to_s
                end
            rescue => e
                actual_output = "Error: #{e.message}"
            end

            # update table
            latest_index = example_cases.length - 1
            example_cases[latest_index][-1] = actual_output
            draw_table.call(example_cases)

            # Compare ASTs
            ast_match = user_ast == mystery_ast

            output_win.setpos(2, 1)
            output_win.clrtoeol

            if ast_match
                output_win.addstr("Code was correct and matched the mystery function!")
            else
                output_win.addstr("Code was incorrect.")
            end

            output_win.refresh

        when 'q'
            break
        else

        end
    end
end
