# frozen_string_literal: true
module Year2026
  class Day03 < Solution
    def part_1
      data.map(&:chars).each_with_index.sum { |row, y| 
        row.each_index.select { row[_1] == "#" }.combination(2).count { |x1,x2| 
          checkRow = data[y + (x2 - x1)]
          (checkRow && checkRow[x1]=="#" && checkRow[x2]=="#")
        }
      }
    end

    def part_2
      trees = data.map(&:chars).each_with_index.with_object(Set.new) { |(row, y), trees|
        row.each_with_index { |col, x|
          trees << [x,y] if(col == "#")
        }
      }
      squares = trees.to_a.combination(2).with_object(Set.new) { |(p1,p2), squares| 
        # 90 degree turns given by: [x-dy, y+dx] and [x+dy, y-dx]
        dx = p2[0] - p1[0]
        dy = p2[1] - p1[1]
        [[-dy,dx],[dy,-dx]].each { |ox, oy|
          p3 = [p1[0]+ox, p1[1]+oy]
          p4 = [p2[0]+ox, p2[1]+oy]
          squares << [p1,p2,p3,p4].sort if(trees.include?(p3) && trees.include?(p4))
        }
      }
      squares.size
    end
  end
end
