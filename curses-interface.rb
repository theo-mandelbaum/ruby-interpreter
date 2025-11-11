require 'curses'

include Curses

# Initialize Curses
init_screen
start_color
curs_set(1)   # Make the cursor visible
cbreak         # Disable line buffering
stdscr.keypad(true) # Enable arrow keys, etc.

begin
    # Draw a border around the whole screen
    stdscr.box('|', '-')
    stdscr.setpos(1, 2)
    stdscr.addstr("Mystery Function: ")

    # Take a file from the command line
    mystery_file = ARGV[0] || "No file provided"
    stdscr.setpos(3, 2)
    stdscr.addstr("Mystery function file name: #{mystery_file}")
    stdscr.refresh

    # Draw a table of parameter return cases
    table_top = 5
    table_left = 2
    col_widths = [6, 6, 10, 10]
    headers = ["a", "b", "expected", "actual"]
    x = table_left

    headers.each_with_index do |h, i|
        stdscr.setpos(table_top, x)
        stdscr.addstr(h.center(col_widths[i]))
        x += col_widths[i]
    end

    example_cases = [
        [1, 2, 3, "-"],
    ]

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

    # Input a new parameter return case
    stdscr.setpos(table_top + example_cases.size + 2, 2)
    stdscr.addstr("Enter new parameters separated by spaces: ")
    stdscr.refresh

    input = stdscr.getstr
    a, b = input.split(" ")
    a = a.to_i
    b = b.to_i

    example_cases << [a, b, "-", "-"]
    draw_table.call(example_cases)

    # Wait for a key press before exiting
    stdscr.setpos(table_top + example_cases.size + 4, 2)
    stdscr.addstr("Press any key to exit")
    stdscr.getch
end
