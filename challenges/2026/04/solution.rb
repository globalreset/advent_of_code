# frozen_string_literal: true
module Year2026
  class Day04 < Solution
    def part_1
      data.sum { |line| findMinPattern(line) }
    end

    def part_2
      findMinPattern(data.join)
    end

    private
      def findMinPattern(line)
        colorIdx = line.chars.each_with_index.with_object({}) { |(c,i), h| 
          (h[c] ||= []) << i if(c!="?")
        }
        (1..).find { |patternLen|
          patternHash = {}
          colorIdx.all? { |c,idx|
            idx.all? { |i| 
              patternHash[i % patternLen] ||= c
              patternHash[i % patternLen] == c 
            }
          }
        }
      end
  end
end
