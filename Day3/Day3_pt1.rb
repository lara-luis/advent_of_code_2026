# frozen_string_literal: true

class Day1

  def initialize
    @tree_coords = Set.new
    @max_map_size = nil
  end

  def store_tree_coords 
    File.foreach("Day3\\input3.txt").with_index do |line, index|
      chars = line.chomp.chars
      @max_map_size = chars.size if @max_map_size.nil?
      chars.each_with_index do |char, i|
        @tree_coords << [index, i] if char == '#'
      end
    end

    @tree_coords
  end 

  def find_tree_count
    min_square_size = 1
    tree_count = 0 
    @tree_coords.each do |coord|
      (min_square_size..@max_map_size).step(1) do |square_size|
        tree_count += 1 if 
        @tree_coords.include?([coord[0] + square_size, coord[1] + square_size]) && 
        @tree_coords.include?([coord[0] + square_size, coord[1]]) && 
        @tree_coords.include?([coord[0], coord[1] + square_size])
      end
    end 
    tree_count
  end 
end

day1 = Day1.new
day1.store_tree_coords.inspect
puts day1.find_tree_count