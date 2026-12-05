# frozen_string_literal: true

class Day1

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

    #puts "Instruction: #{instruction}"
    #puts "New Instruction: #{new_inst}"
    #puts "Regex: #{regex}"

    if new_inst.empty?
     # puts "Single character instruction, returning: #{new_inst}"
      return'b'
    end

    max_size = instruction.length*2
    curr_size = 1
    while curr_size < max_size
      all_comb = new_inst.chars.repeated_permutation(curr_size).map(&:join)
      #puts "All combinations of size #{curr_size}: #{all_comb}"
      res = all_comb.select { |combination| match_pattern?(regex, combination) }
      #puts "Matching combinations: #{res}"
      if res.any?
       # puts "Found matching combinations: #{res}"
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
    # generate combinations
    # validate if matches the mattern
    count = 0

    @instructions.each do |instruction|
      resulting_combination = find_combination(instruction)
      #puts "Resulting combination for instruction '#{instruction}': #{resulting_combination}"
      count += resulting_combination.length if resulting_combination
    end 

    count
  end 

end

day1 = Day1.new
day1.read_instructions
puts day1.count_instructions