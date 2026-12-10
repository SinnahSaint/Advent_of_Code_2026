# frozen_string_literal: true

module Days
  class Day04
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    def part_a
      barcodes = @puzzle_input.lines
      total_instructions = 0
      # 1 -> loop for each line
      barcodes.each do |barcode|
        max = barcode.length
        # 2 -> loop to find length of instructions
        solved = false
        (1..max).each do |num|
          prefix = barcode[0..num]
          multiples = 1

          # 3 -> loop multiples of prefix to test solution
          loop do
            test_instr = prefix * multiples

            test_instr = clip(test_instr, barcode) if test_instr.length > barcode.length
            barcode = clip(barcode, test_instr) if barcode.length > test_instr.length

            unless match_strings(barcode, test_instr)
              break # (out of loop3 for new prefix)
            end

            if test_instr.length < max
              multiples += 1
              next # (in loop 3 for bigger multiple)
            else
              solved = true
            end

            break if solved
          end

          if solved
            total_instructions += num
            break
          end
        end
      end
      total_instructions
    end

    def clip(big, small)
      big[0..small.length]
    end

    def match_strings(real_set, possible_match)
      match = real_set.chars.each_index do |i|
        real = real_set.chars[i]
        poss = possible_match.chars[i]

        next if real == "?"

        poss = real if poss == "?" # real can't be ? because we would have skipped forward
        break false if real == !poss
      end

      return false unless match

      prefix = possible_match
      true
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end

# THOUGHTS
#
# # thinking about day 4

# ```plain
#             b?brb?v
# repeater:   checks          with?set
# b:          bbbX
# b?          b?bRbRX         bR
# b?b:        b?bX
# b?br:       b?brb?X
# b?brb:      b?brbbV         bVbrb
# yay done answer = 5
# ```

# find length of input L

# 1..L do |n|
#   prefix(including_qs) = input first n chars #"b?"

#   multiples = 1
#   loop
#     test_prefixes = prefix * multiples
#     #"b?","b?b?","brbrbr","brbrbrbr"
#     does input start with test_prefixes (clipped to input-length) (allowing for ?)
#       start with means check each letter matches or ? handling

#     if a ? had to match a letter, replace that ? in prefix with the letter # prefix (b?) => (br)
#     if could not match, exit loop break
#     multiples += 1
#   end
#   if got to end of input, return N
# end
