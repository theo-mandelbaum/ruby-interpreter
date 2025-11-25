require 'curses'
require 'debug'
require_relative 'parser'
require_relative 'evaluator'
require_relative 'lexer/lexer'


include Curses

# ------------ Functions to compute the expected answers ------------ #

def func1(a, b)
    sum = a + b
    sum / 2
end

def func2(a, b)
    num = a ** b
    num / 2
end

def func3(a, b)
    a == b
end

def func4(a)
    a - 3.5
end

def func5(a)
    new_arr = a.select { |e| e.is_a?(String) }
    new_arr.length()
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
    else
        [6, 6, 10, 10]
    end

    if which_fn < 4
        headers = ["a", "b", "expected", "actual"]
    else
        headers = ["a", "expected", "actual"]
    end

    example_cases = case which_fn
    when 1
        [[4, 10, func1(4, 10), "-"], [2, 8, func1(2, 8), "-"]]
    when 2
        [[2, 3, func2(2, 3), "-"], [3, 2, func2(3, 2), "-"]]
    when 3
        [["apple", "banana", func3("apple", "banana"), "-"],
        ["dog", "cat", func3("dog", "cat"), "-"]]
    when 4
        [[150, func4(150), "-"], [300, func4(300), "-"]]
    when 5
        [[[1, "hi", 2, "there"], func5([1, "hi", 2, "there"]), "-"],
        [["foo", "bar"], func5(["foo", "bar"]), "-"]]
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
        stdscr.addstr("[t] to test new arguments   [c] test a code input   [q] quit: ")
        stdscr.refresh

        action = stdscr.getstr.chr.downcase

        case action
        when 't'
            stdscr.setpos(1, 2)
            stdscr.clrtoeol
            if which_fn < 4
                stdscr.addstr("Enter parameters (a, b): ")
            else
                stdscr.addstr("Enter parameter a: ")
            end
            stdscr.refresh
            input = stdscr.getstr

            case which_fn
            when 1, 2
                a, b = input.split(" ").map(&:to_i)
            when 3
                a, b = input.split(" ")
            when 4
                a = input.to_f
            when 5
                a = input.split(',').map { |e| Integer(e) rescue e } 
            end

            if which_fn < 4
                example_cases << [a, b, "-", "-"].dup
            else
                example_cases << [a, "-", "-"]
            end
            draw_table.call(example_cases)

            stdscr.box('|', '-')
            draw_table.call(example_cases)
            stdscr.setpos(1, 2)
            stdscr.clrtoeol
            if which_fn < 4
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
                expected = func2(a, b)
            when 3
                expected = func3(a, b)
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

            # binding.break
            user_lexed = Lexer.new(user_code.join("\n"))
            user_tokens = user_lexed.lexer
            # puts "\n\n\n\n\n\n\n\n\n\n\n\\n\n\n\n"
            # user_tokens.each_with_index do |t, i|
            #     puts "#{i}: #{t.type} '#{t.src}'"
            # end
            user_parsed = Parser.new(user_tokens)
            user_ast = user_parsed.parse
            # puts user_ast

            # Parse mystery function from file
            mystery_code = lines[1..-1].join("\n")
            mystery_lexed = Lexer.new(mystery_code)
            mystery_tokens = mystery_lexed.lexer
            # puts "\n\n\n\n\n\n\n\n\n\n\n\\n\n\n\n"
            # user_tokens.each_with_index do |t, i|
            #     puts "#{i}: #{t.type} '#{t.src}'"
            # end
            mystery_parsed = Parser.new(mystery_tokens)
            mystery_ast = mystery_parsed.parse
            # puts mystery_ast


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
