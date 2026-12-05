# frozen_string_literal: true

class Day4

  def initialize
    @instructions = []
  end

  def read_instructions 
    File.foreach("Day4\\input4.txt").with_index do |line, index|
      @instructions << line.chomp
    end
  end 

  def find_combination(instruction)
    new_inst = instruction.gsub('?', '')
    regex = instruction.gsub('?', '.')

    if new_inst.empty?
      return'b'
    end

    max_size = instruction.length*2
    curr_size = 1
    while curr_size < max_size
      all_comb = new_inst.chars.repeated_permutation(curr_size).map(&:join)
      res = all_comb.select { |combination| match_pattern?(regex, combination) }
      if res.any?
        return res.first
      end

      curr_size += 1
    end 
  end 

  def match_pattern?(instruction, combination)
    if combination.length < instruction.length
      combination = combination.ljust(instruction.length*2, combination)
    end

    regex = Regexp.new(instruction)
    regex.match?(combination)
  end 

  def count_instructions
    count = 0

    @instructions.each do |instruction|
      resulting_combination = find_combination(instruction)
      count += resulting_combination.length if resulting_combination
    end 

    count
  end 

end

day1 = Day1.new
day1.read_instructions
puts day1.count_instructions