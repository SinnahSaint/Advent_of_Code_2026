# frozen_string_literal: true

module Days
  class Day06
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input.lines.map(&:strip)
    end

    def part_a
      connected = untangle(@puzzle_input)

      corners = find_corners(connected)

      find_center(corners, connected)
    end

    def find_center(corners, connected)
      # I need to figure out how to dikstra my way from one corner to the others

      # find the 3 short_path between corners[0] and the other 3
      #
      # diagonal_A = path of longest short_path
      #
      # diagonal_B = short_path between corners not in diagonal_A
      #
      # center = the only thing in diagonal_A that matches something in diagonal_B
    end

    def find_corners(input_hash)
      corners = []

      input_hash.each do |key, value|
        corners << key if value.size == 2
      end

      corners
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
