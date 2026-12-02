# frozen_string_literal: true
module Year2026
  class Day02 < Solution
    def part_1
      src = "r"
      data.chars.sum { |c| d = distCalc(src, c); src = c; d }
    end

    def part_2
      src = "r"
      program = data.chars.tally
      steps = 0
      until program.empty?
        dst = 6.downto(1).map { |i| COLORS[(COLORS.index(src) + i) % 6] }.find { |c| program.key?(c) }
        steps += distCalc(src, dst) + (program.delete(dst) - 1)*6
        src = dst
      end
      steps
    end

    private
      COLORS = "roygbv".chars
      def distCalc(src, dst)
        (COLORS.index(dst) - COLORS.index(src) - 1) % 6 + 1
      end
  end
end
