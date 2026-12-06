# frozen_string_literal: true

class Day6

  def initialize
    @connections = Hash.new {|h,k| h[k]=[]} 
  end

  def read_lights
    File.foreach("Day6\\input6.txt").with_index do |line, index|
      light_connection = line.split("-")
      origin = light_connection[0].to_i
      destinations = light_connection[1].chomp.split(",").map{ |l| l.to_i }
      destinations.each do |d|
        @connections[d] << origin
        @connections[origin] << d
      end
    end
    @connections
  end 

  def find_central
    min_value = @connections.values.map(&:size).min
    mins = @connections.select {|k,v| v.size == min_value}

    size = @connections.size

    while @connections.size > 1 && size > mins.size
      mins.each do |m|
        tmp = @connections[m[0]] 
        @connections.delete(m[0])
        tmp.each do |n|
          @connections[n].delete(m[0])         
        end
        size -= 1
      end      
      
      min_value = @connections.values.map(&:size).min
      mins = @connections.select {|k,v| v.size == min_value}
    end

    mins
  end

  def find_intersection(mins)
    mins.map(&:last).reduce(:&)
  end

end

day6 = Day6.new
day6.read_lights
mins= day6.find_central
puts mins