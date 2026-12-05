# frozen_string_literal: true

class Day5

  def initialize
    @buttons = []
  end

  def read_buttons
    File.foreach("Day5\\input5.txt").with_index do |line, index|
      @buttons = line.split(" ")
    end
  end 

  def generate_buttons_alternatives 
    max_combs = 3
    (0..max_combs).flat_map { |k| @buttons.repeated_permutation(k).to_a }
  end 

  def process_button_combination(combination)
    curr_value = 0

    combination.each do |button_op|
      op = button_op.gsub('[', '')
      op = op.gsub(']', '')
      v = process_button(curr_value, op)
      curr_value = v.to_i
    end 
    curr_value
  end

  def process_button(val, button_op)
    if button_op.include?("*")
      mul = button_op.gsub('*', '').to_i
      val = val*mul
    elsif button_op.include?("/")
      div = button_op.gsub('/', '').to_i
      val = (val/div).floor
    elsif button_op.include?("->")
      ind = button_op.index("->")
      v1 = button_op[0..ind-1]
      v2 = button_op[(ind+2)..button_op.length]
      val = (val.to_s.gsub(v1, v2)).to_i
    elsif button_op.include?("oct")
      val = val.to_s(8).to_i
    elsif button_op.include?("bksp")
      val = val.to_s[0..val.to_s.length-2].to_i
    else 
      new_val = button_op
      val = (val.to_s + new_val.to_s).to_i
    end
    val
  end

  def sum_combinations
    button_combinations = generate_buttons_alternatives
    res = Set.new

    button_combinations.each do |comb|  
      r = process_button_combination(comb)
      res << r
    end

    res.sum
  end
end

day5 = Day5.new
day5.read_buttons
puts day5.sum_combinations