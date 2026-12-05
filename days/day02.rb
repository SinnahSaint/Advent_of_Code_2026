# frozen_string_literal: true

module Days
  class Day02
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    DISTANCES = {
      "r" => {
        "r" => 6,
        "o" => 1,
        "y" => 2,
        "g" => 3,
        "b" => 4,
        "v" => 5,
      },
      "o" => {
        "r" => 5,
        "o" => 6,
        "y" => 1,
        "g" => 2,
        "b" => 3,
        "v" => 4,
      },
      "y" => {
        "r" => 4,
        "o" => 5,
        "y" => 6,
        "g" => 1,
        "b" => 2,
        "v" => 3,
      },
      "g" => {
        "r" => 3,
        "o" => 4,
        "y" => 5,
        "g" => 6,
        "b" => 1,
        "v" => 2,
      },
      "b" => {
        "r" => 2,
        "o" => 3,
        "y" => 4,
        "g" => 5,
        "b" => 6,
        "v" => 1,
      },
      "v" => {
        "r" => 1,
        "o" => 2,
        "y" => 3,
        "g" => 4,
        "b" => 5,
        "v" => 6,
      },
    }

    def part_a
      total = 0
      path = "r" + @puzzle_input.strip

      steps = path.chars

      steps.each_cons(2) do |current, instruction|
        total += DISTANCES[current][instruction]
      end

      total
    end

    def part_b
      order = {
        "r" => 1,
        "v" => 2,
        "b" => 3,
        "g" => 4,
        "y" => 5,
        "o" => 6,
      }

      steps = @puzzle_input.strip.chars.sort do |a, b|
        order[a] <=> order[b]
      end

      # puts the starting r at the front
      steps.unshift("r")

      total = 0
      steps.each_cons(2) do |current, instruction|
        total += DISTANCES[current][instruction]
      end

      total
    end

    private

    attr_reader :puzzle_input
  end
end
