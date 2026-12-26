# frozen_string_literal: true

module Days
  class Day06
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input.lines.map(&:strip)
    end

    def part_a
      # Find the center of the web of lights
      #
      # Connections aren't directional; 1-2 means the same thing as 2-1.
      #
      # Loop through connecting all the things to the other things that they're connected to
      fixed = untangle(@puzzle_input)

      # EUREKA! no shaving rectangles required!
      # the only things with only two connections are the four corners
      # find shortest path from one to the other three
      # longest will be the diagonal
      # find shortest path between the two not on that diagonal
      # the point that exists in both diagonal sets is the center
      
    end

    def untangle(input)
      fixed_hash = Hash.new { Set.new }

      input.map do |line|
        both = line.split("-")
        start = both[0]
        rest_of_it = both[1].split(",")

        fixed_hash[start] += rest_of_it
        # this will amend the value
        rest_of_it.each do |num|
          fixed_hash[num] += [start]
        end
      end

      fixed_hash
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end
