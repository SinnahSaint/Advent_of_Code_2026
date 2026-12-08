# frozen_string_literal: true

require_relative "../../days/day04"

RSpec.describe "Days::Day04" do
  let(:day_runner) { Days::Day04.new(puzzle_input) }

  let(:puzzle_input) do
    <<~INPUT
      rgbrgbrgbr
      ?rv
      o??v???y
      ??bg?v??
      ??b?????
      ???
    INPUT
  end

  describe "#part_a" do
    it "returns the correct value for part A" do
      expect(day_runner.part_a).to eq 16
    end
  end

  describe "#part_b" do
    it "returns the correct value for part B" do
      expect(day_runner.part_b).to eq "PENDING_B"
    end
  end
end
