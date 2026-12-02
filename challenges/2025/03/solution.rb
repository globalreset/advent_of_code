# frozen_string_literal: true
module Year2025
  class Day03 < Solution
    def part_1
      data.sum { |digits| max_joltage(digits, 2) }
    end

    def part_2
      data.sum { |digits| max_joltage(digits, 12) }
    end

    private
      def max_joltage(digits, count)
        count.downto(1).reduce(0) { |val, remaining|
          m = digits[..-remaining].max
          digits = digits.drop(digits.index(m)+1)
          val*10 + m
        }
      end

      # @!method data
      #   @return [Array<Array<Integer>>]
      
      def process_input(line)
        line.chars.map(&:to_i)
      end
  end
end
