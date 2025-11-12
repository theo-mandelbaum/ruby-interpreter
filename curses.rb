require 'curses'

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

puts func5([1, "a", 2])