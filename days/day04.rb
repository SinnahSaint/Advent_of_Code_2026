# frozen_string_literal: true

module Days
  class Day04
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
    end

    def part_a
      barcodes = @puzzle_input.lines
      total_instructions = barcodes.each do |barcode|        
        # 1 = loop for each line
        instructions = (1...barcode.length) do |num|       
          # 2 = loop to find length of instructions
          prefix = barcode.first(num)
          multiples = 1
          max_length = barcode.length
          
          # 3 = loop multiples of prefix to test solution
            test_instr = prefix * multiples
        
            # (clip to length) if test_instr.length > barcode.length
            # (clip to length) if barcode_length > test_instr.length
            
          

            unless match_arrays(barcode.chars, test_instr.chars)
              break #(out of loop3 for new prefix)
            
            if test_instr.length < max.length
              multiples += 1 next #(in loop 3 for bigger multiple) 
            #
            # Thanks to those conditionals, we only continue if
            #  the test_instr matches the entirelength of the barcode
            # need to break out of 3 and 2 to get the next barcode      
          # end
          num
        end
      end
    end
    def match_arrays(true_set,possible_match)
      # if a ? in possible_match paired with a letter in true_set, 
      # replace that ? in prefix with the letter 
      #(eg: prefix [b?]->[br] so later multiples would be [brbrbr])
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
