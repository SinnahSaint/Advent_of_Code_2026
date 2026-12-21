# frozen_string_literal: true

require_relative "../../days/day05"

RSpec.describe "Days::Day05" do
  let(:day_runner) { Days::Day05.new(puzzle_input) }

  let(:puzzle_input) do
    <<~INPUT
      [9] [*9] [/2] [1->9] [oct] [bksp]
    INPUT
  end

  describe "#part_a" do
    it "returns the correct value for part A" do
      expect(day_runner.part_a).to eq 4268
    end
  end

  describe "#part_b" do
    it "returns the correct value for part B" do
      expect(day_runner.part_b).to eq 35_332_647
      # I checked and the triangular number is 49_995_000
      # so it's unfortunately NOT every number from 1 to 9_999
    end
  end
end

# example A results
# 0: (no buttons pushed)
# 1: [9][oct][bksp]
# 2: [9][/2][/2]
# 4: [9][/2]
# 5: [9][oct][/2]
# 8: [9][*9][bksp]
# 9: [9]
# 11: [9][oct]
# 13: [9][oct][oct]
# 36: [9][/2][*9]
# 40: [9][*9][/2]
# 49: [9][9][/2]
# 81: [9][*9]
# 89: [9][*9][1->9]
# 99: [9][9]
# 119: [9][oct][9]
# 121: [9][*9][oct]
# 143: [9][9][oct]
# 729: [9][*9][*9]
# 819: [9][*9][9]
# 891: [9][9][*9]
# 999: [9][9][9]
