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
        next if btn_str.match(/none/)

        if btn_str.match(/oct/)
          public_send(:oct_btn)
          next
        end

        if btn_str.match(/bksp/)
          public_send(:bksp_btn)
          next
        end

        if btn_str.match(/->/)
          public_send(:chg_btn, btn_str)
          next
        end

        if btn_str.match(/u{0x2A}/u)
          public_send(:multi_btn, btn_str)
          next
        end

        if btn_str.match(/u{0x2F}/u)
          public_send(:div_btn, btn_str)
          next
        end

        public_send(:num_btn, btn_str)
      end
    end

    # -------- this is full of maybes

    def oct_btn
      @timer = @timer.divmod(8).join("").to_i
      # maybe like this?
      # divmod will return array of whole "eights" and loose "ones"
      # might be a prob if the whole "eights" is higher than seven
    end

    def bksp_btn
      return if @timer == 0

      (@timer / 10).to_i # skooches decimal and tosses the fraction
    end

    # --------- these btn_str.to_i aren't correct
    # just putting something in for now while working on other stuff
    def num_btn(btn_str)
      a_num = btn_str.to_i

      if @timer == 0
        @timer = a_num
      else
        (@timer * 10) + a_num # skootches decimal and adds a_num
      end
    end

    def multi_btn(btn_str)
      a_num = btn_str.to_i
      @timer *= a_num
    end

    def div_btn(btn_str)
      a_num = btn_str.to_i
      @timer /= a_num
    end

    def chg_btn(btn_str)
      a_num = btn_str.to_i[0]
      b_num = btn_str.to_i[1]
      @timer.gsub(a_num, b_num)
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
