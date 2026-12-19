# frozen_string_literal: true

module Days
  class Day05
    def initialize(puzzle_input)
      @btns_avail = puzzle_input.split(" ")
      @btns_avail << "none"
      @timer = 0
      @timers_possible = Set[]
    end

    def part_a
      # finding every number make-able with three or fewer button presses
      combo = ""
      puts "buttons available: #{@btns_avail}"
      @btns_avail.each do |btn_1|
        @btns_avail.each do |btn_2|
          @btns_avail.each do |btn_3|
            combo = [btn_1, btn_2, btn_3]
            puts "trying combo: #{combo}"
            @timer = 0
            press_btns(combo)
            @timers_possible << @timer
            puts "got #{@timer}. Set is now #{@timers_possible}"
            # start at 0 and activate each button to get the total
            # add combo to times possible if total not already there
          end
        end
      end
      total = 0
      @timers_possible.each { |timer| total += timer }
      total
    end

    def press_btns(combo)
      combo.each do |btn_str|
        puts "btn_str='#{btn_str}'"

        next if btn_str.match("none")

        if btn_str.match("oct")
          public_send(:oct_btn)
          next
        end

        if btn_str.match("bksp")
          public_send(:bksp_btn)
          next
        end

        if btn_str.match(/->/)
          a_num = btn_str.split("")[1].to_i
          b_num = btn_str.split("")[4].to_i
          puts "num A is #{a_num}"
          puts "num B is #{b_num}"
          public_send(:chg_btn, a_num, b_num)
          next
        end

        if btn_str.match(/\*/)
          a_num = btn_str.split("")[2].to_i
          puts "num A is #{a_num}"
          public_send(:multi_btn, a_num)
          next
        end

        if btn_str.match(%r{/})
          a_num = btn_str.split("")[2].to_i
          puts "num A is #{a_num}"
          public_send(:div_btn, a_num)
          next
        else
          a_num = btn_str.split("")[1].to_i
          puts "num A is #{a_num}"
          public_send(:num_btn, a_num)
          next
        end
      end
    end

    def oct_btn
      @timer = @timer.to_s(8).to_i
      # to string 8 makes a string of the octal digits
      # then to i makes those an integer again for firther maths
    end

    def bksp_btn
      return if @timer == 0

      @timer /= 10 # skooches decimal and tosses the fraction
    end

    def num_btn(a_num)
      @timer = if @timer == 0
                 a_num
               else
                 (@timer * 10) + a_num # skootches decimal and adds a_num
               end
    end

    def multi_btn(a_num)
      @timer *= a_num
    end

    def div_btn(a_num)
      @timer /= a_num
    end

    def chg_btn(a_num, b_num)
      @timer = @timer.to_s.gsub(a_num.to_s, b_num.to_s).to_i
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end

# def all_btns
#   { "[A]" => num_btn(btn_str),
#     "[*A]" => multi_btn(btn_str),
#     "[/A]" => div_btn(btn_str),
#     "[A->B]" => chg_btn(btn_str),
#     "[oct]" => oct_btn,
#     "[bksp]" => bksp_btn, }
# end
