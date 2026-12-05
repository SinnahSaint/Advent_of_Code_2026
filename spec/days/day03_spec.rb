# frozen_string_literal: true

require_relative "../../days/day03"

RSpec.describe "Days::Day03" do
  # 1
  let(:exampleA1) do
    <<~INPUT
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
    INPUT
  end

  # 2
  let(:exampleA2) do
    <<~INPUT
      #...#
      .....
      ..#.#
      .....
      #.#.#
    INPUT
  end
  # 5
  let(:exampleA3) do
    <<~INPUT
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
    INPUT
  end
  # 30
  let(:exampleA4) do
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
      day_runner = Days::Day03.new(exampleA1)
      expect(day_runner.part_a).to eq 1
    end

    it "returns the correct value for part A example 2" do
      day_runner = Days::Day03.new(exampleA2)
      expect(day_runner.part_a).to eq 2
    end

    it "returns the correct value for part A example 3" do
      day_runner = Days::Day03.new(exampleA3)
      expect(day_runner.part_a).to eq 5
    end

    it "returns the correct value for part A example 4" do
      day_runner = Days::Day03.new(exampleA4)
      expect(day_runner.part_a).to eq 30
    end
  end

  # 1
  let(:exampleB1) do
    <<~INPUT
      ....#..
      .......
      #......
      .......
      ......#
      .......
      ..#....
    INPUT
  end

  # 6
  let(:exampleB2) do
    <<~INPUT
      ..#....
      ....#..
      .#....#
      ...#...
      #....#.
      ..#....
      ....#..
    INPUT
  end

  #  5
  let(:exampleB3) do
    <<~INPUT
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
    INPUT
  end

  # 196
  let(:exampleB4) do
    <<~INPUT
      #######
      #######
      #######
      #######
      #######
      #######
      #######
    INPUT
  end

  describe "#part_b" do
    it "returns the correct value for part B example B1" do
      day_runner = Days::Day03.new(exampleB1)
      expect(day_runner.part_b).to eq 1
    end

    it "returns the correct value for part B example B2" do
      day_runner = Days::Day03.new(exampleB2)
      expect(day_runner.part_b).to eq 6
    end

    it "returns the correct value for part B example B3" do
      day_runner = Days::Day03.new(exampleB3)
      expect(day_runner.part_b).to eq 5
    end

    it "returns the correct value for part B example B4" do
      day_runner = Days::Day03.new(exampleB4)
      expect(day_runner.part_b).to eq 196
    end
  end
end
