# frozen_string_literal: true

module Days
  class Day01
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    def get_sorted
      lines = @puzzle_input.lines

      tally = lines.tally

      tally.sort_by { |key, value| value }
    end

    def total_pairs(pairs)
      keys = pairs.to_h.keys

      numbers = keys.map(&:to_i)

      total = numbers.reduce do |result, next_value|
        result * next_value
      end

      total.to_s
    end

    def part_a
      sorted = get_sorted

      pairs = sorted.last(3)

      total_pairs(pairs)
    end

    def part_b
      sorted = get_sorted

      pairs = sorted.first(3)

      total_pairs(pairs)
    end

    private

    attr_reader :puzzle_input
  end
end
