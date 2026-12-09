# frozen_string_literal: true

class Day1

  def initialize
    @map = []
  end

  def read
    File.foreach("Day9\\input9.txt").with_index do |line, index|
      @map << line.chomp.chars
    end
    @map
  end 

  def replace_guesses(col, row)
    curr_symbol = @map[row][col]
    up_blocked = false
    down_blocked = false
    left_blocked = false
    right_blocked = false
    changed = false 
    size = @map.length-1

    if(curr_symbol == ".")
      # time to guess it
      
      if(row == 0)
        up_blocked = true
      end

      if(col == 0)
        left_blocked = true
      end

      if(col == size)
        right_blocked = true
      end

      if(row == size)
        down_blocked = true
      end

      if(row > 0 && 
        (@map[row - 1][col] == "#" || @map[row - 1][col] == "L" || @map[row - 1][col] == "J" || @map[row][col - 1] == "-"))
        # up is blocked
        up_blocked = true
      end

      if(row < size && 
        (@map[row + 1][col] == "#" || @map[row + 1][col] == "F" || @map[row + 1][col] == "7" || @map[row][col - 1] == "-"))
        # down is blocked
        down_blocked = true
      end

      if(col > 0 && 
        (@map[row][col - 1] == "#" || @map[row][col - 1] == "7" || @map[row][col - 1] == "J" || @map[row][col - 1] == "|"))
        # left is blocked
        left_blocked = true
      end

      if(col < size && 
        (@map[row][col + 1] == "#" || @map[row][col + 1] == "F" || @map[row][col + 1] == "L" || @map[row][col - 1] == "|"))
        # right is blocked
        right_blocked = true
      end

      if(col > 0 && col < size && (@map[row][col-1] == "F" || @map[row][col-1] == "L") && 
        (@map[row][col+1] == "J" || @map[row][col+1] == "7"))   
        @map[row][col] = "-"
        changed
      end

      if(row > 0 && row < size && (@map[row-1][col] == "F" || @map[row-1][col] == "7") && 
        (@map[row+1][col] == "L" || @map[row+1][col] == "J")) 
        @map[row][col] = "|"
        changed
      end

      #puts "row, col: " + row.to_s + "," + col.to_s + " " + " up_blocked:" + up_blocked.to_s + " down_blocked:" + down_blocked.to_s + 
      #  " left_blocked: " + left_blocked.to_s + " right_blocked: " + right_blocked.to_s

      if (up_blocked && down_blocked)
        @map[row][col] = "-"
        changed = true
        #puts "row and col changed to - " + row.to_s + " " + col.to_s
      elsif left_blocked && right_blocked
        @map[row][col] = "|"
        changed = true
        #puts "row and col changed to | " + row.to_s + " " + col.to_s
      elsif up_blocked && left_blocked
        @map[row][col] = "F"
        changed = true
        #puts "row and col changed to F " + row.to_s + " " + col.to_s
      elsif up_blocked && right_blocked
        @map[row][col] = "7"
        changed = true
        #puts "row and col changed to 7 " + row.to_s + " " + col.to_s
      elsif down_blocked && left_blocked
        @map[row][col] = "L"
        changed = true
        #puts "row and col changed to L " + row.to_s + " " + col.to_s
      elsif down_blocked && right_blocked
        @map[row][col] = "J"
        changed = true
        #puts "row and col changed to J " + row.to_s + " " + col.to_s 
      end
    end 

    #puts @map.each { |row| p row }
    changed
  end 

  def iterate_guesses
    changed = true
    while changed
      changed = false
      (0..@map.length - 1).each do |row|
        (0..@map[row].length - 1).each do |col|
          changed |= replace_guesses(col, row)
        end
      end
    end
  end 

  def get_map
    @map
  end

  def print_sum
    # | takes 2 microseconds to print.
    # - takes 3 microseconds to print.
    # F takes 5 microseconds to print.
    # 7 takes 7 microseconds to print.
    # L takes 11 microseconds to print.
    # J takes 13 microseconds to print.
    print_base = {
      "|" => 2,
      "-" => 3,
      "F" => 5,
      "7" => 7,
      "L" => 11,
      "J" => 13
    }.freeze
    total_sum = 0

    (0..@map.length - 1).each do |row|
        (0..@map[row].length - 1).each do |col|
          curr_symbol = @map[row][col]
          if curr_symbol != "#" && curr_symbol != "."
            value = print_base[curr_symbol]*(1 + row + col*1000) 
            #puts "row, col " + row.to_s + "," + col.to_s + " " + curr_symbol + " value: " + value.to_s
            total_sum += value.to_i
          end 
        end
    end
    total_sum
  end
end

day1 = Day1.new
day1.read
day1.iterate_guesses
puts day1.get_map.each { |row| p row }
puts day1.print_sum