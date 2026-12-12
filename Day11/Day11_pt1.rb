# frozen_string_literal: true

class Day11

  def initialize
    @acc = 2026
  end

  def calculate 
     File.open('Day11\\input11.txt', 'r') do |f|
      f.each_line do |line|
        if line.include?(">")
          compare_factor = line.index(">")
          compare_value = line[compare_factor+1..].strip!.to_i
          runs = @acc > compare_value
          
          if runs
            calculate_expression(line, true)
          end

        elsif line.include?("<")
          compare_factor = line.index("<")
          compare_value = line[compare_factor+1..].strip!.to_i
          runs = @acc < compare_value

          if runs
            calculate_expression(line, true)
          end
        else 
          calculate_expression(line, false)
        end
      end
    end
    @acc
  end 

  def calculate_expression(line, has_if)
    line = line.gsub("acc = ", "")
    tmp_i_if = line.index("if")-1 if has_if
    line = line[0..tmp_i_if]  if has_if
    puts " resulting line " + line   
            
    separator = line.include?("+") ? "+" : "-"
    starts_negative = line[0] == "-"
    result = line.split(separator) if !starts_negative
    result = line[1..].split(separator) if starts_negative
    val1 = result[0].strip! != "acc" ? result[0].to_i : @acc
    val2 = result[1].strip! != "acc" ? result[1].to_i : @acc

    val1 = -val1 if starts_negative

    if separator == "+"
      @acc = val1 + val2
    else 
      @acc = val1 - val2
    end
  end
end

day11 = Day11.new
puts day11.calculate