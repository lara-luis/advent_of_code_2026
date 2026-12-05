# frozen_string_literal: true

class Day3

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

    @tree_coords.sort
  end 

  def is_square?(coord1, coord2, coord3, coord4)
    coords = [coord1, coord2, coord3, coord4]

    dists = coords.combination(2).map do |(x1, y1), (x2, y2)|
      (x2 - x1)**2 + (y2 - y1)**2
    end

    sorted = dists.sort
    side_size = dists[0]
    sorted[0, 4].all? { |d| d == side_size }
  end 

  def find_tree_count
    min_square_size = 1
    squares = Set.new
    tree_array = @tree_coords.to_a
    tree_array.each_with_index do |coord1, i|
      tree_array[i + 1..-1].each_with_index do |coord2, j|
        x_central = (coord1[0] + coord2[0]) / 2.0
        y_central = (coord1[1] + coord2[1]) / 2.0
        dx = (coord2[0] - coord1[0])
        dy = (coord2[1] - coord1[1])
        coord3 = [x_central - dy, y_central + dx]
        coord4 = [x_central + dy, y_central - dx]

        if @tree_coords.include?(coord3) && @tree_coords.include?(coord4)
          squares << [coord1, coord2, coord3, coord4].sort
        end

        coord3 = [coord1[0] + dy, coord1[1] - dx]
        coord4 = [coord2[0] + dy, coord2[1] - dx]

        if @tree_coords.include?(coord3) && @tree_coords.include?(coord4)
          squares << [coord1, coord2, coord3, coord4].sort
        end
      end 
    end 
    squares
  end 
end

day1 = Day1.new
day1.store_tree_coords
puts day1.find_tree_count.count