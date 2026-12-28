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
      puts "main edge = #{main_edge}"

      first_corner = main_edge[0]
      second_corner = main_edge[-1]
      distance = main_edge.size - 1
      # Find two corners connected by one edge and then use them
      # to triangulate the center because this is a square grid of lights
      # (would need three corners for a rectangle)

      first_arc = find_arc(connected, first_corner, distance)
      second_arc = find_arc(connected, second_corner, distance)

      # crossover = find something in second that matches first

      puts "first = #{first_corner}"
      puts "second = #{second_corner}"
      puts "distance = #{distance}"
    end

    def find_arc(grid, start, radius)
      distances_from_start = Hash.new(default_value:infinity)
      processing = []
      processing << start
      # breadth first crawl/search to find the distances
      until processing.empty?
        current, connections = processing.pop
        # I guess I need to know where "the one I'm figuring out now" came from 
        # and add one to that but, how to track where it came from is currently unknown
        # 
        # next if distances_from_start[current] < "the one I'm figuring out now"
        # 
        # Add  current => "the one I'm figuring out now" to distances_from_start
        #
        # unless "the one I'm figuring out now" >= radius add the connections 
        # so we don't add them if they're not needed
        connections.map(&:>> processing)
      end
      # create the array of just the light labels along the arc
      arc = []
      distances_from_start.map do |light, distance|
        arc << light if distance == radius
      end

      arc
    end

    def find_an_edge(corners, edge_lights)
      puts "corners: #{corners}"
      puts "edge_lights: #{edge_lights}"

      edge = []
      light = corners.first # ["a", Set["b", "c", "d"]]

      corners = corners.except(light[0])

      edge << light

      loop do
        # light_name = light[0]
        # light_links = light[1]
        puts "light=#{light}"
        light[1].each do |next_light|
          if corners.key?(next_light)
            light = [next_light, corners[next_light]]
            corners = corners.delete(next_light)
            edge << light
            return edge
            # we're done. GTFO
          elsif edge_lights.key?(next_light)
            light = [next_light, edge_lights[next_light]]
            edge_lights.delete(next_light)
            edge << light
            break
            # we're not done yet but this one is.
            # get out of here and start the next one
          else
            next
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
