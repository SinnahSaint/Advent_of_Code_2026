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

      # puts "first = #{first_corner}"
      # puts "second = #{second_corner}"
      # puts "distance = #{distance}"

      # crossover = find something in second that matches first
      first_arc.intersection(second_arc).first.to_i
    end

    # returns array of labels that are exactly radius from start
    def find_arc(graph, start, radius)
      # puts "-----"
      distances_from_start = Hash.new(Float::INFINITY)

      queue = [start]
      done = []
      distances_from_start[start.first] = 0

      # breadth first crawl/search to find the distances
      until queue.empty?
        # puts "QUEUE: #{queue}"
        # puts "DONE: #{done}"

        pair = queue.shift
        current, connections = pair

        connections.each do |connection|
          new_dist = 1 + distances_from_start[current]
          next if new_dist > radius

          if new_dist < distances_from_start[connection]
            # update distance
            distances_from_start[connection] = new_dist
          end
          connection_pair = [connection, graph[connection]]
          unless done.include?(connection) || queue.include?(connection_pair)
            # puts "pushing #{connection} onto queue"
            queue.push(connection_pair)
          end
        end
        done << current

      end
      # create the array of just the light labels along the arc
      arc = []
      distances_from_start.each do |light, distance|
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
