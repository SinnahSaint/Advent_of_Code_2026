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
    end

    private

    attr_reader :puzzle_input
  end
end
