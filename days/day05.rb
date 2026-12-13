# frozen_string_literal: true

module Days
  class Day05
    def initialize(puzzle_input)
      @btns_avail = puzzle_input.split(" ")
      @btns_avail.push("none")
      @timer = 0
      @times_possible = {}
    end

    def part_a
      # finding every number make-able with three or fewer button presses
      # (then check sum)
      combo = ""
      @btns_avail.each do |btn_1|
        @btns_avail.each do |btn_2|
          @btns_avail.each do |btn_3|
            combo = [btn_1, btn_2, btn_3]
            puts combo
            # start at 0 and activate each button to get the total
            # add combo to times possible if total not already there
          end
        end
      end
    end

    def all_btns
      { "[A]" => num_btn(a_num),
        "[*A]" => multi_btn(a_num),
        "[/A]" => div_btn(a_num),
        "[A->B]" => chg_btn(a_num, b_num),
        "[oct]" => oct_btn,
        "[bksp]" => bksp_btn, }
    end

    def oct_btn
      @timer = @timer
    end

    def bksp_btn
      return if @timer == 0

      @timer.pop
    end

    def num_btn(a_num)
      if @timer = 0
        @timer = a_num
      else
        @timer.push(a_num)
      end
    end

    def multi_btn(a_num)
      @timer *= a_num
    end

    def div_btn(a_num)
      @timer /= a_num
    end

    def chg_btn(a_num, b_num)
      @timer.gsub(a_num, b_num)
    end

    def part_b
      "PENDING_B"
    end

    private

    attr_reader :puzzle_input
  end
end
