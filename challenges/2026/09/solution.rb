# frozen_string_literal: true
module Year2026
  class Day09 < Solution
    # @input is available if you need the raw data input
    # Call `data` to access either an array of the parsed data, or a single record for a 1-line input file

    def part_1
      grid = data.each_with_index.with_object({}) { |(line,y), grid| 
        line.chars.each_with_index { |c, x|
          grid[[x,y]] = c
        }
      }

      begin
        updated = 0 < grid.select { _2 == "." }.keys.count { |c|
          candidates = SHAPES.keys.select { |shape|
            DIR.all? { |d, f|
              n = grid[f.call(c)]
              if(n.nil? || n=="#")
                !SHAPES[shape].include?(d)
              elsif(n!=".")
                SHAPES[shape].include?(d) == SHAPES[n].include?(OPPOSITE[d])
              else
                true
              end
            }
          }
          grid[c] = candidates.first if(candidates.size==1)
          candidates.size==1
        }
      end while updated
      grid.select { |k,v| ![".","#"].include?(v) }.keys.sum { |c| (1 + c[1] + 1000*c[0])*PRINT[grid[c]] }
    end

    def part_2
      nil
    end

    private
      DIR = {
        :N => ->((x, y)) { [x, y - 1] },
        :S => ->((x, y)) { [x, y + 1] },
        :E => ->((x, y)) { [x + 1, y] },
        :W => ->((x, y)) { [x - 1, y] },
      }  
      SHAPES = {
        "|" => [:N, :S], "-" => [:E, :W],
        "F" => [:S, :E], "7" => [:S, :W],
        "L" => [:N, :E], "J" => [:N, :W],
      }
      OPPOSITE = { :N => :S, :S => :N, :E => :W, :W => :E }
      PRINT = {
        "|" => 2, "-" => 3, "F" => 5,
        "7" => 7, "L" => 11, "J" => 13
      }
         
      def process_dataset(set)
        set = [
          "..........",
          ".|.F..|...",
          "..|....-..",
          "...L.F-..J",
          "L...#...-.",
          ".....-...|",
          "..7#L..|..",
          "|.........",
          "..||..-.-.",
          ".........."
        ]
      end
  end
end
