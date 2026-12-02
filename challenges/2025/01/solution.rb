# frozen_string_literal: true
module Year2025
  class Day01 < Solution

    def part_1
      pos = 50
      zeroCnt = 0
      data.each { |v| pos = (pos + v) % 100; zeroCnt += 1 if(pos==0); }
      zeroCnt
    end

    def part_2
      pos = 50
      zeroCnt = 0
      data.each { |v|
        remainder = v.abs % 100
        zeroCnt += v.abs/100
        if(remainder > 0 && pos != 0)
          zeroCnt += 1 if (v>0) ? pos + remainder >= 100 : pos - remainder <= 0
        end
        pos = (pos + v) % 100
      }
      zeroCnt
    end

    # @!method data
    #   @return [Array<Integer>]
    private
      SIGN = { "L" => -1, "R" => 1 }
      # Processes each line of the input file and stores the result in the dataset
      def process_input(line)
        SIGN[line[0]] * line[1..].to_i
      end
  end
end
