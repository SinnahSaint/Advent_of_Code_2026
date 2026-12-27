# frozen_string_literal: true

module Days
  class Day06
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input.lines.map(&:strip)
    end

    def part_a
      connected = fully_connect(@puzzle_input)
      corners = filter_lights(connected, 2)
      edges = filter_lights(connected, 3)

      # h'okay, so... I now have the corners and the edges
      # I can start at one corner and walk along finding
      # my way to another corner through the edges. That
      # will give me the info on which corners are connected so I can do the diagonals
      edges

      #
      # find the 3 short_path between corners[0] and the other 3
      #
      # diagonal_A = path of longest short_path
      #
      # diagonal_B = short_path between corners not in diagonal_A
      #
      # center = the only thing in diagonal_A that matches something in diagonal_B
    end

    def filter_lights(hash, connections)
      filtered = {}

      hash.each do |key, value|
        filtered[key] = value if value.size == connections
      end

      filtered
    end

    def fully_connect(input)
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
