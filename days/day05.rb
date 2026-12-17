# frozen_string_literal: true

module Days
  class Day05
    def initialize(puzzle_input)
      @btns_avail = puzzle_input.split(" ")
      @btns_avail << "none"
      @timers_possible = Set[]
    end

    def part_a
      # finding every number make-able with three or fewer button presses
      combo = ""
      puts "buttons available: #{@btns_avail}"
      @btns_avail.each do |btn_1|
        @btns_avail.each do |btn_2|
          @btns_avail.each do |btn_3|
            timer = 0
            combo = [btn_1, btn_2, btn_3]
            puts "trying combo: #{combo}"
            press_btns(combo, timer)
            @timers_possible << timer
            puts "got #{timer}. Set is now #{@timers_possible}"
            # start at 0 and activate each button to get the total
            # add combo to times possible if total not already there
          end
        end
      end
      total = 0
      @timers_possible.each { |timer| total += timer }
      total
    end

    def press_btns(combo, timer)
      combo.each do |btn_str|
        next if btn_str.match(/none/)

        if btn_str.match(/oct/)
          public_send(:oct_btn, timer)
          next
        end

        if btn_str.match(/bksp/)
          public_send(:bksp_btn, timer)
          next
        end

        if btn_str.match(/->/)
          a_num = btn_str.split("")[1].to_i
          b_num = btn_str.split("")[4].to_i
          puts "num A is #{a_num}"
          puts "num B is #{b_num}"
          public_send(:chg_btn, a_num, b_num, timer)
          next
        end

        if btn_str.match(/u{0x2A}/u)
          a_num = btn_str.split("")[2].to_i
          puts "num A is #{a_num}"
          public_send(:multi_btn, a_num, timer)
          next
        end

        if btn_str.match(/u{0x2F}/u)
          a_num = btn_str.split("")[2].to_i
          puts "num A is #{a_num}"
          public_send(:div_btn, a_num, timer)
          next
        else
          a_num = btn_str.split("")[1].to_i
          puts "num A is #{a_num}"
          public_send(:num_btn, a_num, timer)
        end
      end
    end

    def oct_btn(timer)
      timer = timer.to_s(8).to_i
      # to string 8 makes a string of the octal digits
      # then to i makes those an integer again for firther maths
    end

    def bksp_btn(timer)
      return if timer == 0

      (timer / 10).to_i # skooches decimal and tosses the fraction
    end

    def num_btn(a_num, timer)
      timer = if timer == 0
                a_num
              else
                (timer * 10) + a_num # skootches decimal and adds a_num
              end
    end

    def multi_btn(a_num, timer)
      timer *= a_num
    end

    def div_btn(a_num, timer)
      timer /= a_num
    end

    def chg_btn(a_num, b_num, timer)
      timer = timer.to_s.gsub(a_num.to_s, b_num.to_s).to_i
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
