# frozen_string_literal: true

require_relative "../../days/day03"

RSpec.describe "Days::Day03" do
  # 1
  let(:example1) do
    <<~INPUT
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
    INPUT
  end

  # 2
  let(:example2) do
    <<~INPUT
      #...#
      .....
      ..#.#
      .....
      #.#.#
    INPUT
  end
  # 5
  let(:example3) do
    <<~INPUT
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
    INPUT
  end
  # 30
  let(:example4) do
    <<~INPUT
      #####
      #####
      #####
      #####
      #####
    INPUT
  end

  describe "#part_a" do
    it "returns the correct value for part A example 1" do
      day_runner = Days::Day03.new(example1)
      expect(day_runner.part_a).to eq 1
    end

    it "returns the correct value for part A example 2" do
      day_runner = Days::Day03.new(example2)
      expect(day_runner.part_a).to eq 2
    end

    it "returns the correct value for part A example 3" do
      day_runner = Days::Day03.new(example3)
      expect(day_runner.part_a).to eq 5
    end

    it "returns the correct value for part A example 4" do
      day_runner = Days::Day03.new(example4)
      expect(day_runner.part_a).to eq 30
    end
  end

  describe "#part_b" do
    xit "returns the correct value for part B" do
      expect(day_runner.part_b).to eq "PENDING_B"
    end
  end
end
