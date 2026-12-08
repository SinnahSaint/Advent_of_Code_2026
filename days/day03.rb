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
        # topleft = @grid[y][x] will be a tree because we don't get here if it isn't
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
      [max_vertical(y)].max
    end

    def count_tilted_squares(y, x)
      tilted_found = 0
      largest_square = max_tilted_sidelength(y, x)
      # can't tilt sidelength 1
      (2..largest_square).each do |side_length|
        max_steps = [x, side_length - 1].min
        # found the problem! https://www.rubyguides.com/2019/09/ruby-next-break-keywords/
        (1..max_steps).each do |slide|
          topright = @grid[y + slide][x + side_length - slide]
          next slide unless topright == "#"

          bottomleft = @grid[y + side_length - slide][x - slide]
          next slide unless bottomleft == "#"

          bottomright = @grid[y + side_length][x + side_length - slide - slide]
          next slide unless bottomright == "#"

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
    end

    private

    attr_reader :puzzle_input
  end
end
