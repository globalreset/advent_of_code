# frozen_string_literal: true
module Year2026
  class Day01 < Solution
    
    def part_1
      data.last(3).reduce(:*)
    end

    def part_2
      data.first(3).reduce(:*)
    end

    private
      def process_input(line)
        line.to_i
      end

      def process_dataset(set)
        set.tally.to_a.sort_by(&:last).map(&:first)
      end
  end
end
