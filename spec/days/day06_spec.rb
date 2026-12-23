# frozen_string_literal: true

require_relative "../../days/day06"

RSpec.describe "Days::Day06" do
  let(:day_runner) { Days::Day06.new(puzzle_input) }

  let(:puzzle_input) do
    <<~INPUT
      7-8
      6-9,8
      1-4,6
      5-7,6,2
      9-2,4
      3-1
      8-3
    INPUT
  end

  describe "#part_a" do
    it "returns the correct value for part A" do
      expect(day_runner.part_a).to eq 6
    end
  end

  describe "#part_b" do
    it "returns the correct value for part B" do
      expect(day_runner.part_b).to eq "PENDING_B"
    end
  end
end
