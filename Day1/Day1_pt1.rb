# frozen_string_literal: true

class Day1

  def initialize
    @map = Hash.new
  end

  def calculate_ids 
     File.open('Day1\\input1.txt', 'r') do |f|
      f.each_line do |line|
        box_id =  line.chomp.to_i
        @map[box_id] = @map.key?(box_id) ? @map[box_id] + 1 : 0
      end
    end

    res = @map.sort_by { |key, value| value }.reverse.to_h
    res.first(3).map(&:first).reduce(:*)
  end 
end

day1 = Day1.new
puts day1.calculate_ids