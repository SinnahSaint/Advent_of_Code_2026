# frozen_string_literal: true

require_relative "../../days/day02"

RSpec.describe "Days::Day02" do
  describe "#part_a" do
    it "returns the correct value for example 1" do
      day_runner = Days::Day02.new("obbvb")
      expect(day_runner.part_a).to eq 16
    end

    it "returns the correct value for example 2" do
      day_runner = Days::Day02.new("roygbv")
      expect(day_runner.part_a).to eq 11
    end

    it "returns the correct value for example 3" do
      day_runner = Days::Day02.new("vbgyor")
      expect(day_runner.part_a).to eq 30
    end

    it "returns the correct value for example 4" do
      day_runner = Days::Day02.new("vvvvvv")
      expect(day_runner.part_a).to eq 35
    end
  end

  describe "#part_b" do
    let(:day_runner) { Days::Day02.new(puzzle_input) }

    let(:puzzle_input) do
      <<~INPUT
        placeholder
      INPUT
    end

    it "returns the correct value for part B" do
      expect(day_runner.part_b).to eq "PENDING_B"
    end
  end
end
