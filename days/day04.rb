# frozen_string_literal: true

module Days
  class Day04
    def initialize(puzzle_input)
      @puzzle_input = puzzle_input
      @prefix = ""
    end

    def part_a
      barcodes = @puzzle_input.lines.map(&:strip)

      total_instructions = 0
      # 1 -> loop for each line
      barcodes.each do |barcode|
        max = barcode.length
        # 2 -> loop to find length of instructions
        solved = false
        (1..max).each do |num|
          @prefix = barcode[0...num]
          @multiples = 1
          # 3 -> loop multiples of prefix to test solution
          loop do
            test_instr = @prefix * @multiples
            test_instr = clip(test_instr, barcode) if test_instr.length > barcode.length

            unless match_strings(clip(barcode, test_instr), test_instr)
              break # (out of loop3 for new prefix)
            end

            if test_instr.length < max
              @multiples += 1
            else
              solved = true
              break
            end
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
      big[0...small.length]
    end

    def match_strings(real_set, possible_match)
      real = real_set.chars
      poss = possible_match.chars
      puts "matching #{possible_match} to the real #{real_set}"

      real.each_index do |i|
        next if real[i] == "?"

        puts "#{real[i]} vs #{poss[i]}"

        if poss[i] == "?"
          puts "before: prefix = #{@prefix}"
          @prefix.gsub!("?", real[i])
          puts "after: prefix = #{@prefix}"
          puts "poss=#{poss[i]} & real=#{real[i]}"
          poss[i] = real[i]
          puts "poss=#{poss[i]} & real=#{real[i]}"
        end
        puts "#{@prefix}"
        return true if real[i] == poss[i]
      end
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end
