# frozen_string_literal: true

require_relative "../../days/day01"

RSpec.describe "Days::Day01" do
  let(:day_runner) { Days::Day01.new(puzzle_input) }

  let(:puzzle_input) do
    <<~INPUT
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
    INPUT
  end

  describe "#part_a" do
    it "returns the correct value for part A" do
      expect(day_runner.part_a).to eq "186276"
    end
  end

  describe "#part_b" do
    it "returns the correct value for part B" do
      expect(day_runner.part_b).to eq "PENDING_B"
    end
  end
end
