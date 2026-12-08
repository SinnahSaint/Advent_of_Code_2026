# frozen_string_literal: true

module Days
  class Day04
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    def part_a
      "PENDING_A"
      # thoughts:
      # they all seem to have 8 or less
      # possibles are r,o,y,g,b,v
      # any with all ? or only 1 kind of letter = 1 instruction
      # any with multiple kinda of letters will have at least that many instructions(but maybe more)
      #
      # Pretty sure this is the kinda thing I'm looking for but still working on a solid comprehension
      # https://stackoverflow.com/questions/29481088/how-can-i-tell-if-a-string-repeats-itself-in-python
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end
