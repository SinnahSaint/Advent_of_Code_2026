# frozen_string_literal: true

module Days
  class Day03
    def initialize(puzzle_input)
      @squares = 0

      @grid = puzzle_input.lines.map do |line|
        line.chars
      end
    end

    def part_a
      @grid.each_with_index do |row, y|
        row.each_with_index do |cell, x|
          next if cell == "."

          @squares += count_straight_squares(y, x)
        end
      end
      @squares
    end

    def count_straight_squares(y, x)
      squares_found = 0
      largest_square = max_straight_sidelength(y, x)

      (1..largest_square).each do |side_length|
        # topleft = grid[y][x] will be a tree because we don't get here if it isn't
        topright = @grid[y][x + side_length]
        bottomleft = @grid[y + side_length][x]
        bottomright = @grid[y + side_length][x + side_length]

        squares_found += 1 if topright == "#" && bottomleft == "#" && bottomright == "#"
      end
      squares_found
    end

    def max_horizontal(y, x)
      row = @grid[y]
      row.length - x - 1
    end

    def max_vertical(y)
      @grid.length - y - 1
    end

    def max_straight_sidelength(y, x)
      [max_horizontal(y, x), max_vertical(y)].min
    end

    def max_tilted_sidelength(y, x)
      [max_horizontal(y, x), max_vertical(y)].max
    end

    def count_tilted_squares(y, x)
      tilted_found = 0
      largest_square = max_tilted_sidelength(y, x)

      (2..largest_square).each do |side_length|
        max_steps = [x, side_length - 1].min
        (1..max_steps).each do |slide|
          topright = @grid[y + slide][x + side_length - slide]
          next unless topright == "#"

          bottomleft = @grid[y + side_length - slide][x + slide]
          next unless bottomleft == "#"

          bottomright = @grid[y + side_length][x + side_length - slide - slide]
          next unless bottomright == "#"

          tilted_found += 1
        end
      end
      tilted_found
    end

    def part_b
      @grid.each_with_index do |row, y|
        row.each_with_index do |cell, x|
          next if cell == "."

          @squares += count_straight_squares(y, x)
          @squares += count_tilted_squares(y, x)
        end
      end
      @squares

      # Thoughts:
      # - dykestra? mamhatan distance from/to all the trees?
      #   - not sure if tat would give us funky shapes but I'm not sure how it could (assuming we have the shortest distances)
      #
      # - anchoring top left means just short of 1/4 rotation clockwise does cover all possible squares
      #   - rotation counter clockwise imediately raises top right to higher row so it would have been caught already
      #   - rotation to full 1/4 circle means bottom left lies on same row as top left and would have been caught earlier
      #
      # - this means all valid rotated squares have:
      #     - TopRight is always to the right of TopLeft/Anchor, and BottomLeft to the left of TopLeft.
      #     - TR & BL are on rows lower than TL
      #     - BottomRight could be any column/row between/below TR & BL (assuming correct sidelengths)
      #
      # - going to need guardrails to catch corner checks leaving the grid
      #   - permutations that leave the grid clearly won't have trees in those spots so they won't count
      #   - others in the arc may exist
      # -  tiny squares where the corners abutt are not rotateable. (there must be space between to rotate)
      #   - eg: .##. They can't rotate because they'd have to have a space .#.. and that's really a .#.#
      #         .##.                                                       #.#.                     ....
      #                                                                    .#..                     .#.#
    end

    private

    attr_reader :puzzle_input
  end
end

# okay so
#
# | . # . # . .
# | . . . . . .
# | . # . # . .
# This square has a side_length of 2, and a max_tilt of 1 due to x being 1
# (the other half of max-tilt is also 1 )
#
# | . # . . # .
# | . . . . . .
# | . . . . . .
# | . # . . # .
#
# This square has a sidelength of 3 and a max_tilt of 1 due to x being 1
# (the other half of max_tilt is 2)
#
# | . . . . . . # . . #
# | . . . . . . . . . .
# | . . . . . . . . . .
# | . . . . . . # . . #
#
# This square has
#
#
# yeah, no, it's impossibe for bottom right to catch up with bottom left before the x kicks in for the left
# So the problem is likely out of bounds on the right.... no that's dumb. The right and bottom can't go out of bounds
# Am I stopping before 90*?
#
#
# | . . # . # . . . # . |   Side length 2
# | . . . . . . . # . # |
# | . . # . # . . . # . |   one step
# | . . . . . . . . . . |
# | . # . . # . . . . . |   side length 3
# | . . . . . . . . . . |
# | . . . . . . . . . . |
# | . # . . # . . . . . |
# | . . . . . . . . . . |
# | . . . . . # . . . . |   two steps
# | . . . # . . . . . . |
# | . . . . . . # . . . |
# | . . . . # . . . . . |
#
#
# oh wait a tick... I'm tryign to tilt length 1 arg...
#
# well that fixed that but didn't help
