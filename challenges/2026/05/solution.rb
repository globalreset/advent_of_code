# frozen_string_literal: true
module Year2026
  class Day05 < Solution
    def part_1
      (1..3).each.with_object(Set.new) { |i, values|
        data.split(" ").repeated_permutation(i) { |ops|
          display = "0"
          ops.each { |op| 
            display = transform(display, op).to_i.to_s 
          }
          values << display.to_i
        }
      }.sum
    end

    def part_2
      values = Set.new
      queue = ["0"]
      operations = data.split(" ")
      until queue.empty?
        display = queue.pop
        values << display.to_i
        operations.each{ |op| 
          d = transform(display, op)
          queue << d unless(d.size()>4 || values.include?(d.to_i))
        }
      end
      values.sum
    end

    private
      def transform(display, op)
        t = case op
          when /\[(\d+)\]/ then (display + Regexp.last_match(1))
          when /\[\*(\d+)\]/ then (display.to_i * Regexp.last_match(1).to_i).to_s
          when /\[\/(\d+)\]/ then (display.to_i / Regexp.last_match(1).to_i).to_s
          when /\[(\d+)->(\d+)\]/ then (display.gsub(Regexp.last_match(1), Regexp.last_match(2)))
          when /\[oct\]/ then (display.to_i.to_s(8))
          when /\[bksp\]/ then (display.slice(0...-1))
          end
        t = "0" if(t.size()==0)
        t.to_i.to_s # extra conversion to remove leading zeroes
      end
  end
end
