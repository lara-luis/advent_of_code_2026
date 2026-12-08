# frozen_string_literal: true

class Day7

  def initialize
    # key, <X,Y,FROM>
    @coords = Hash.new 
    @shovel_coords = []
    @coords_to_calculate = Set.new
    @solved = Hash.new
  end

  def read
    File.foreach("Day7\\input7.txt").with_index do |line, index|
      line = line.chomp
      if line.include?("at")
        tmp = line.split(" is at ")
        place = tmp[0]
        coord = tmp[1].split(',')
        @coords[place] = [coord[0],coord[1]] 
        @solved[place] = [coord[0],coord[1]]
      elsif line.include?("from")
        tmp = line.split(" is ")
        place = tmp[0]
        from_i = tmp[1].index('from')
        coord = tmp[1][0..from_i-2].split(',')
        reference = tmp[1][from_i+5..]
        @coords[place] = [coord[0],coord[1], reference] 
      elsif line.include?("between")
        tmp = line.split("is between")
        place = tmp[0].strip!
        t = tmp[1].split('and')
        @coords[place] = [t[0].strip!,t[1].strip!] 

        if line.include?("SHOVEL")
          @shovel_coords = @coords[place]
        end 
      end
    end
    @coords
  end 

  def is_integer?(value)
    Integer(value)
    true
  rescue ArgumentError, TypeError
    false
  end

  def halfway_coords(coord_1, coord_2)
    diff_1 = (coord_1[0].to_i-coord_2[0].to_i).abs
    diff_2 = (coord_1[1].to_i-coord_2[1].to_i).abs

    min_coord_1 = [coord_1[0].to_i, coord_2[0].to_i].min 
    min_coord_2 = [coord_1[1].to_i, coord_2[1].to_i].min

    [min_coord_1 + diff_1/2, min_coord_2 + diff_2/2]
  end

  def find_coords_to_calculate
    queue = Set.new
    queue << @shovel_coords[0]
    queue << @shovel_coords[1]
    queue << "SHOVEL"

    while !queue.empty?
      to_process = queue.first
      queue.delete(to_process)
      if !@solved.key?(to_process)
        get_info = @coords[to_process]
        if is_integer?(get_info[0])
          # B is +17,-161 from A scenario
          if !@solved.key?(get_info[2])
            queue << get_info[2]
            queue << to_process
          else
            reference_coords = @solved[get_info[2]]
            @solved[to_process] = [
              get_info[0].to_i + reference_coords[0].to_i,
              get_info[1].to_i + reference_coords[1].to_i
            ]
          end
        else
          if @solved.key?(get_info[0]) && @solved.key?(get_info[1])
            coord_1 = @solved[get_info[0]]
            coord_2 = @solved[get_info[1]]
            res = halfway_coords(coord_1, coord_2)
            @solved[to_process] = [res[0], res[1]]     
          end

          if !@solved.key?(get_info[0])
            queue << get_info[0]
            queue << to_process
          end

          if !@solved.key?(get_info[1])
            queue << get_info[1]
            queue << to_process
          end 
        end
      end
    end
  end

  def shovel
      @solved["SHOVEL"]  
  end
end

day7 = Day7.new
puts day7.read
day7.find_coords_to_calculate
puts day7.shovel