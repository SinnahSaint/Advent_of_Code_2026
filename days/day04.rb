# frozen_string_literal: true

module Days
  class Day04
    def initialize(puzzle_input)
      @barcodes = puzzle_input.lines.map(&:strip)
      @instructions = ""
    end

    def part_a
      total_instructions = 0
      @barcodes.each do |barcode|
        (1..barcode.length).each do |count|
          @instructions = barcode[0...count]
          next unless check_instructions(barcode, @instructions)

          puts @instructions
          total_instructions += count
          break
        end
      end
      total_instructions
    end

    def part_b
      "PENDING_B"
    end

    private

    def check_instructions(barcode, letter_group)
      (1...barcode.length).each do |repeat|
        try = letter_group * repeat
        puts try

        break false unless try.chars.each_with_index do |char, index|
          return true if barcode.chars[index].nil?

          if char == "?"
            @instructions.chars[index] = barcode.chars[index]
            letter_group.chars[index] = barcode.chars[index]
            puts @instructions
          end

          break false unless char == barcode.chars[index]
        end
      end
    end

    attr_reader :puzzle_input
  end
end

# THOUGHTS
# thoughts:
# they all seem to have 8 or less
# possibles are r,o,y,g,b,v
# any with all ? or only 1 kind of letter = 1 instruction
# any with multiple kinda of letters will have at least that many instructions(but maybe more)
#
# Pretty sure this is the kinda thing I'm looking for but still working on a solid comprehension
# https://stackoverflow.com/questions/29481088/how-can-i-tell-if-a-string-repeats-itself-in-python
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
