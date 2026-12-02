# frozen_string_literal: true

class Day2

  def initialize
    @curr_pos = 'r'
    @curr_pos_index = '0'
    @path = "roygbv"
    @program = ''
    @distance = 0

    #roygbv
    @map = {
      'r' => "rvbgyo",
      'o' => "orvbgy",
      'y' => "yorvbg",
      'g' => "gyorvb",
      'b'=> "bgyorv",
      'v' => "vbgyor"
    }
  end

  def get_instructions
    input = File.open("Day2\\input2.txt", "r") { |file| file.read }
    input
  end

  def calculate_distance(instructions)
    @curr_pos_index = @path.index(@curr_pos)
    instructions.chars.each do |p| 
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

  def recalculate_program(instructions)
    new_program = ""
    # roygbv

    instructions = 'r' + instructions 
    init = 0
    i = 0
    instructions_array = instructions.chars
    length = instructions.chars.length

    while i < length do 
      p = instructions_array[i]
      if p == 'X' 
        i += 1 
        next
      end 

      break if p.nil?

      priority = @map.fetch(p)
      priority.chars.each do |c|
        idx =  instructions_array[i+1..].index(c)
        next if idx.nil?
        indx = idx + i + 1

        instructions_array.insert(i+1, c)
        instructions_array.delete_at(indx+1)
        length += 1
        break
      end
      i += 1
    end

    instructions_array[1..]
  end
end

day2 = Day2.new
instructions = day2.get_instructions
instructions = day2.recalculate_program(instructions).join
puts instructions
puts day2.calculate_distance(instructions.to_s)