# frozen_string_literal: true %>

class Solution
  def self.part_1(*input)
    new(*input).part_1
  end

  def self.part_2(*input)
    new(*input).part_2
  end

  def initialize(input)
    @input = input
  end

  # Puzzle input, one entry per line (or the single line itself for one-line input).
  # Override process_input/process_dataset in a solution to change the shape;
  # add a matching @return tag there to keep editor completion accurate.
  # @return [Array<String>, String]
  def data
    @data ||= begin
                processed = @input.lines(chomp: true).map do |line|
                  process_input line
                end

                processed.length == 1 ? processed.first : process_dataset(processed)
              end
  end

  private
    def process_input(line)
      line
    end

    def process_dataset(set)
      set
    end
end
