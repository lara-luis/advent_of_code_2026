# frozen_string_literal: true

class Day2

  def initialize
    @curr_pos = 'r'
    @curr_pos_index = '0'
    @path = "roygbv"
    @program = ''
    @distance = 0
  end

  def calculate_distance
    input = File.open("Day2\\input2.txt", "r") { |file| file.read }
    instructions = input.chars
    @curr_pos_index = @path.index(@curr_pos)
    instructions.each do |p| 
      index_of_next = @path.index(p) 
      if index_of_next > @curr_pos_index
        curr_distance = (index_of_next - @curr_pos_index).abs 
      else 
        curr_distance = (index_of_next + (6 - @curr_pos_index)).abs
      end
      @distance += curr_distance
      @curr_pos_index = index_of_next
    end
    puts @distance
  end 
end

day2 = Day2.new
puts day2.calculate_distance