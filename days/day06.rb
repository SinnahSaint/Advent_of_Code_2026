# frozen_string_literal: true

module Days
  class Day06
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input.lines.map(&:strip)
    end

    def part_a
      connected = fully_connect(@puzzle_input)
      corners = filter_lights(connected, 2)
      edge_lights = filter_lights(connected, 3)

      # h'okay, so... I now have the corners and the edges
      # I can start at one corner and walk along finding
      # my way to another corner through the edges. That
      # will give me the info on which corners are connected so I can do the diagonals
      main_edge = find_an_edge(corners, edge_lights)
      first_corner = main_edge[0]
      second_corner = main_edge[-1]
      distance = main_edge.size - 1

      puts "first = #{first_corner}"
      puts "second = #{second_corner}"
      puts "distance = #{distance}"
      # Find two corners connected by one edge and then use them
      # to triangulate the center because this is a square grid of lights
      # (would need three corners for a rectangle)
    end

    def find_an_edge(corners, edge_lights)
      edge = []
      edge << corners.first
      light = corners.first

      loop do
        light.each_index do |i|
          if corners.keys.include?(light[i])
            edge << corners[light[i]]
            return edge
            # we're done. GTFO
          else
            edge << edge_lights[light[i]]
            light = edge_lights[light[i]]
            break
            # we're not done yet but this one is.
            # get out of here and start the next one
          end
        end
      end
    end

    def filter_lights(hash, connections)
      filtered = {}

      hash.each do |key, value|
        filtered[key] = value if value.size == connections
      end

      filtered
    end

    def fully_connect(input)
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
