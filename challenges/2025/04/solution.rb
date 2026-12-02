# frozen_string_literal: true
module Year2025
  class Day04 < Solution
    DIR = [[0,1], [1,0], [1,1], [0,-1], [-1,0], [-1,-1], [1,-1], [-1,1]]

    def part_1
      rolls = get_rolls(data)
      rolls.count { |k|
        (DIR.count{ |dx,dy| rolls.include?([k[0]+dx, k[1]+dy]) } < 4)
      }
    end

    def part_2
      rolls = get_rolls(data)
      todo = rolls.clone
      startCnt = rolls.size
      until todo.empty? 
        p = todo.first
        todo.delete(p)
        next unless rolls.include?(p)
        neighbors = DIR.map{|dx,dy| [p[0]+dx, p[1]+dy]}
        next unless neighbors.count { |n| rolls.include?(n) } < 4
        rolls.delete(p)
        # recheck neighbors to see if removing this roll freed them up
        neighbors.each { |n| todo << n if(rolls.include?(n))}
      end
      startCnt - rolls.size
    end

    private
      def get_rolls(d)
        d.map(&:chars).each_with_index.with_object(Set.new) { |(row, y), rolls|
          row.each_with_index { |col, x|
            rolls << [x,y] if(col == "@")
          }
        }
      end
  end
end
