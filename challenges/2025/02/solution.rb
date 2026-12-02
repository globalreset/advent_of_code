# frozen_string_literal: true
module Year2025
  class Day02 < Solution
    def part_1
      invalidId = Set.new
      data.each { |v|
        Range.new(*v.split("-").map(&:to_i)).each{ |n|
          s = n.to_s
          if(s.length%2==0 && s[0..(s.length/2-1)] == s[(s.length/2)..])
            invalidId << n
          end
        }
      }
      invalidId.sum
    end

    def part_2
      invalidId = Set.new
      data.each { |v|
        Range.new(*v.split("-").map(&:to_i)).each{ |n|
          invalidId << n if(n.to_s =~ /^(\d+)\1+$/)
        }
      }
      invalidId.sum
    end

    private
      # Editor type hint for `data` -- update to match process_input/process_dataset
      # @!method data
      #   @return [Array<String>]

      # Processes each line of the input file and stores the result in the dataset
      def process_input(line)
        line.split(",")
      end
  end
end
