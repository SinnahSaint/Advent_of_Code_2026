# frozen_string_literal: true

module Days
  class Day03
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    def part_a
      squares = 0

      grid = @puzzle_input.lines.map do |line|
        line.chars
      end

      # finding top left trees
      grid.each_with_index do |row, y|
        row.each_with_index do |cell, x|
          next if cell == "."

          squares += count_squares(grid, y, x)
        end
      end
      squares
    end

    def count_squares(grid, y, x)
      squares_found = 0
      row = grid[y]
      largest_vertical = grid.length - y - 1
      largest_horizontal = row.length - x - 1
      largest_square = [largest_horizontal, largest_vertical].min

      (1..largest_square).each do |side_length|
        # topleft = grid[y][x] will be a tree because we don't get here if it isn't
        topright = grid[y][x + side_length]
        bottomleft = grid[y + side_length][x]
        bottomright = grid[y + side_length][x + side_length]

        squares_found += 1 if topright == "#" && bottomleft == "#" && bottomright == "#"
      end
      squares_found
    end

    def part_b
      "PENDING_B"
      # Thoughts:
      # - dykestra? mamhatan distance from/to all the trees?
      #   - not sure if tat would give us funky shapes but I'm not sure how it could (assuming we have the shortest distances)
      # - anchoring top left means just short of 1/4 rotation clockwise does cover all possible squares
      #   - rotation counter clockwise imediately raises top right to higher row so it would have been caught already
      #   - rotation to 1/4 circle means bottom left lies on same row as top left and would have been caught earlier
      #   - this also means all valid rotated squares have:
      #     - two corners to the right of TopLeft/Anchor, and one corner to the left of TL
      #       - TR is sidelength from TL and sidelength from BR
      #       - BR is sidelenth from TR and BL
      #       - BL is also sidelength from TL and BR
      #     - all of those corners are on rows lower than TL
      # - going to need guardrails to catch corner checks leaving the grid
      #   - permutations that leave the grid clearly won't have trees in those spots so they won't count
      #   - others in the arc may exist
      # -  tiny squares where the corners abutt are not rotateable. (there must be space between to rotate)
      #   - eg: .##. They can't rotate because they'd have to have a space .#. and that's really a #.#
      #         .##.                                                       #.#                     ...
      #                                                                    .#.                     #.#
    end

    private

    attr_reader :puzzle_input
  end
end
