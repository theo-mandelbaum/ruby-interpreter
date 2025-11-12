require 'curses'
# require_relative './mystery_fns/mystery-function1.txt'
# require_relative './mystery_fns/mystery-function2.txt'
# require_relative './mystery_fns/mystery-function3.txt'
# require_relative './mystery_fns/mystery-function4.txt'
# require_relative './mystery_fns/mystery-function5.txt'

include Curses

# ------------ Functions to compute the expected answers ------------ #

def func1(a, b)
    sum = a + b
    sum / 2
end

def func2(a, b)
    num = a ** b
    return 0 if num == 0
    return 1 if num == 1
    arr = Array.new(num, 0)
    arr[0] = 0
    arr[1] = 1
    (2..num - 1).each do |i| 
        arr[i] = arr[i-1] + arr[i-2]
    end
    arr[num-1]
end

def func3(a, b)
    a_low = a.downcase
    b_low = b.downcase
    return a if a_low < b_low
    return b if b_low < a_low
end

def func4(a)
    over_150 = a * 2 / 3
    whole = over_150.round
    "About #{whole}%."
end

def func5(a)
    new_arr = a.filter { |e| e.is_a?(String) }
    new_arr.length()
end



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
    col_widths = [6, 6, 10, 10]
    headers = ["a", "b", "expected", "actual"]

    example_cases = [
        [4, 10, 7, "-"],
    ]

    x = table_left
    headers.each_with_index do |h, i|
        stdscr.setpos(table_top, x)
        stdscr.addstr(h.center(col_widths[i]))
        x += col_widths[i]
    end

    draw_table = lambda do |cases|
        cases.each_with_index do |row, i|
            x = table_left
            row.each_with_index do |cell, j|
                stdscr.setpos(table_top + i + 1, x)
                stdscr.addstr(cell.to_s.center(col_widths[j]))
                x += col_widths[j]
            end
        end
        stdscr.refresh
    end

    draw_table.call(example_cases)

    # Code box area
    code_top = table_top + example_cases.size + 3
    code_height = 5
    code_width = 50
    code_win = Window.new(code_height, code_width, code_top, 2)
    code_win.box('|', '-')
    code_win.setpos(1, 1)
    code_win.addstr("Enter your code here:")
    code_win.refresh

    # Output area
    output_top = code_top + code_height + 1
    output_win = Window.new(code_height, code_width, output_top, 2)
    output_win.box('|', '-')
    output_win.setpos(1, 1)
    output_win.addstr("Entered code output / errors:")
    output_win.refresh

    # Input loop for multiple tries
    loop do
        # Get new params
        stdscr.setpos(1, 2)
        stdscr.clrtoeol
        if which_fn < 4
            stdscr.addstr("Enter parameters (a, b) or 'q' to quit: ")
        else
            stdscr.addstr("Enter parameter a or q to quit: ")
        end
        stdscr.refresh
        input = stdscr.getstr
        if input.strip.downcase == 'q'
            break
        end

        if which_fn < 4
            a, b = input.split(" ").map(&:to_i)
        else
            a = input.to_i
        end
        example_cases << [a, b, "-", "-"].dup
        draw_table.call(example_cases)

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

        # Get users code
        user_code = []
        (code_height - 2).times do |i|
            code_win.setpos(i + 2, 1)
            code_win.clrtoeol
            code_win.refresh
            line = code_win.getstr
            user_code << line
        end

        # Run users code
        example_cases.each_with_index do |row, index|
            begin
                latest_index = example_cases.length - 1
                val1, val2 = example_cases[latest_index][0..1]
                result = eval(user_code.join("\n"))
                example_cases[latest_index][-1] = result
            rescue => e
                example_cases[index][-1] = "Error"
                output_win.setpos(2, 1)
                output_win.clrtoeol
                output_win.addstr("Error: #{e.message}")
            end
        end
        draw_table.call(example_cases)
        output_win.refresh
    end
end
