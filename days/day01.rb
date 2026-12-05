# frozen_string_literal: true

module Days
  class Day01
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    def part_a
      lines = @puzzle_input.lines

      tally = lines.tally

      sorted = tally.sort_by { |key, value| value }

      pairs = sorted.last(3)

      keys = pairs.to_h.keys

      numbers = keys.map(&:to_i)

      total = numbers.reduce do |result, next_value|
        result * next_value
      end

      total.to_s
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end
