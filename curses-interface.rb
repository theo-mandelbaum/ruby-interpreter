require 'curses'

include Curses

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
        lines = File.readlines(mystery_file).map(&:chomp)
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
        stdscr.addstr("Enter parameters (a, b) or 'q' to quit: ")
        stdscr.refresh
        input = stdscr.getstr
        if input.strip.downcase == 'q'
            break
        end

        a, b = input.split(" ").map(&:to_i)
        example_cases << [a, b, "-", "-"]
        draw_table.call(example_cases)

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
                val1 = row[0]
                val2 = row[1]
                result = eval(user_code.join("\n"))
                example_cases[index][-1] = result

                output_win.setpos(2, 1)
                output_win.clrtoeol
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

def func5(arr)
    new_arr = arr.filter { |e| e.is_a?(String) }
    new_arr.length()
end