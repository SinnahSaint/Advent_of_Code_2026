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
      # finding top left trees
      @grid.each_with_index do |row, y|
        row.each_with_index do |cell, x|
          next if cell == "."

          @squares += count_straight_squares(y, x)
        end
      end
      @squares
    end

    def count_straight_squares(anchor_y, anchor_x)
      squares_found = 0
      largest_square = max_straight_sidelength(anchor_x, anchor_y)

      (1..largest_square).each do |side_length|
        # topleft = grid[y][x] will be a tree because we don't get here if it isn't
        topright = @grid[anchor_y][anchor_x + side_length]
        bottomleft = @grid[anchor_y + side_length][anchor_x]
        bottomright = @grid[anchor_y + side_length][anchor_x + side_length]

        squares_found += 1 if topright == "#" && bottomleft == "#" && bottomright == "#"
      end
      squares_found
    end

    def max_horizontal(anchor_x, anchor_y)
      row = @grid[anchor_y]
      row.length - anchor_x - 1
    end

    def max_vertical(anchor_y)
      @grid.length - anchor_y - 1
    end

    def max_straight_sidelength(anchor_x, anchor_y)
      [max_horizontal(anchor_x, anchor_y), max_vertical(anchor_y)].min
    end

    def max_tilted_sidelength(anchor_x, anchor_y)
      [max_horizontal(anchor_x, anchor_y), max_vertical(anchor_y)].max
    end

    def max_rotation_steps(anchor_x, anchor_y)
      [anchor_x, max_vertical].min
    end

    def part_b
      "PENDING_B"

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
