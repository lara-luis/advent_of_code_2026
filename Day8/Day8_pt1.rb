# frozen_string_literal: true

class Day8

  def initialize
    @seed = ""
    @start = ""
    @length = ""
  end

  def read
    File.foreach("Day8\\input8.txt").with_index do |line, index|
      @seed = line.chomp.gsub("Seed: ", "") if index == 0
      @start = line.chomp.gsub("Password start: ", "").to_i if index == 1
      @length = line.chomp.gsub("Password length: ", "").to_i if index == 2
    end
  end 

  def build_string
    intended_size = @start + @length
    curr_size = @seed.length
    curr_string = @seed

    n = 0

    while curr_size < intended_size
      tmp = curr_string[n..n+n]
      curr_string += tmp.reverse
      curr_size = curr_string.length
      n +=1 
    end

    curr_string
  end

  def find_password(full_string)
    full_string[@start-1..@start+@length-2]
  end
end

day8 = Day8.new
day8.read
full_string = day8.build_string
puts day8.find_password(full_string)