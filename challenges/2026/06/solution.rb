# frozen_string_literal: true
module Year2026
  class Day06 < Solution
    # @input is available if you need the raw data input
    # Call `data` to access either an array of the parsed data, or a single record for a 1-line input file

    def data2
      [
        "7-8",
        "6-9,8",
        "1-4,6",
        "5-7,6,2",
        "9-2,4",
        "3-1",
        "8-3"
      ]
    end

    def part_1
      graph = getNodes
      visited = Set.new
      nxtNodes = graph.select { _2.size() == 2 }.keys.to_set # start from corners
      until nxtNodes.size == 1
        nxtNodes = nxtNodes.each_with_object(Set.new) { |n, nxt|
          visited << n
          graph[n].each { nxt << _1 unless (visited.include?(_1)) }
        }
      end
      nxtNodes.first
    end

    def part_2
      graph = getNodes
      corners = graph.select { _2.size() == 2 }.keys
      topRow = [corners.first] #find one whole side from the start corner
      until (topRow.first!=topRow.last && corners.include?(topRow.last))
        topRow << graph.select { _2.size() <= 3 && _2.include?(topRow.last) && !topRow.include?(_1) }.keys.first
      end

      rem = graph.keys.to_set - topRow.to_set
      rows = [topRow]
      coords = {}
      until rem.empty?
        rows << rows.last.map { |p| 
          graph[p].select { rem.include?(_1) }.first
        }
        rem -= rows.last.to_set
      end
      rows.each_with_index { |row, y|
        row.each_with_index { |id, x|
          coords[id] = [x,y]
        }
      }

      delta12_ref = coordDelta(REF[1], REF[2])
      delta13_ref = coordDelta(REF[1], REF[3])
      delta23_ref = coordDelta(REF[2], REF[3])
      t = TRANSFORM.find { |f| 
        coordDelta(f.call(coords[1]),f.call(coords[2]))==delta12_ref && 
        coordDelta(f.call(coords[1]),f.call(coords[3]))==delta13_ref &&
        coordDelta(f.call(coords[2]),f.call(coords[3]))==delta23_ref
      }
      x1, y1 = t.call(coords[1])
      shift_x, shift_y = [REF[1][0] - x1, REF[1][1] - y1]
      target_x, target_y = t.call(coords[2026])
      "#{target_x+shift_x},#{target_y+shift_y}"
    end

    private
      REF = { 1=>[47,30], 2=>[29,59], 3=>[56,35] } # puzzle input

      TRANSFORM = [
        ->((x,y)){[x,y]}, ->((x,y)){[-x,y]}, ->((x,y)){[x,-y]}, ->((x,y)){[-x,-y]},
        ->((x,y)){[y,x]}, ->((x,y)){[-y,x]}, ->((x,y)){[y,-x]}, ->((x,y)){[-y,-x]}
      ]

      def coordDelta(p1,p2)
        [p2[0] - p1[0], p2[1] - p1[1]]
      end

      def getNodes
        data.each_with_object({}) { |line, g| 
          line = line.split("-")
          n = line[0].to_i
          line[1].split(",").map(&:to_i).each { 
            (g[n] ||= Set.new) << _1
            (g[_1] ||= Set.new) << n
          }
        }
      end
  end
end
