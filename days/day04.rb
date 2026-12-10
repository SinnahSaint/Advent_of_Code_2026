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
        max_length = barcode.length
        # 2 -> loop to find length of instructions
        (1..max.length).each do |num||
          
          prefix = barcode.first(num)
          multiples = 1
          
          # 3 -> loop multiples of prefix to test solution
          # loop_while(solved == false) do
            # solved = false
            # test_instr = prefix * multiples

            # clip(test_instr, barcode) if test_instr.length > barcode.length
            # clip(barcode, test_instr) if barcode.length > test_instr.length

            # unless match_strings(barcode, test_instr)
            #   break #(out of loop3 for new prefix)
            # end
            
            # if test_instr.length < max.length
            #   multiples += 1
            #   next #(in loop 3 for bigger multiple) 
            # end

            # Thanks to those conditionals, we only continue if
            #  the test_instr matches the entirelength of the barcode
            # need to break out of 3 and 2 to get the next barcode      
            # solved = true
          # end

          total_instructions += num
          break
        end
      end
      total_instructions
    end

    def clip(big, small)
      true
    end

    def match_arrays(real_set,possible_match)
      real_set.chars.each_with_index do |char, i|
      next if char == "?"
      next if char == possible_match.chars[i]
      # if a ? in possible_ma tch paired with a letter in true_set, 
      # replace that ? in prefix with the letter 
      #(eg: prefix [b?]->[br] so later multiples would be [brbrbr])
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
