# frozen_string_literal: true
module Year2026
  class Day07 < Solution
    # @input is available if you need the raw data input
    # Call `data` to access either an array of the parsed data, or a single record for a 1-line input file

    def part_1
      #c = get_coordinates(get_hash, "SHOVEL")
      #"#{c[0]},#{c[1]}"
      v = resolve(var("SHOVEL"), get_expressions)
      "#{v[1][0].to_i},#{v[1][1].to_i}"
    end

    def part_2
      v = resolve(var("X"), get_expressions)
      "#{v[1][0].to_i},#{v[1][1].to_i}"
    end

    private
      # store every equation as a coefficient var hash and a vector
      def var(n)
        # 1r to force rational number, otherwise we get incorrect rounding
        [{n=>1r}, Vector[0,0]] # just name no vector
      end
      def literal(v)
        [{}, v] # just vector no name
      end

      #normalize every input as an equation, 
      # "Y is at p" becomes "Y - p = 0", 
      #    stored as [{Y=>1},-p]
      # "Y is at d from X" becomes "Y - X - p = 0", 
      #    stored as [{Y=>1, X=>-1},-p]
      # "Y is between X and Z" becomes "2Y - X - Z = 0", 
      #    stored as [{Y=>2,X=>-1,Z=>-1},v[0,0]]
      def get_expressions
        data.map.with_object({}) { |line, subst|
          expr = 
            case(line)
              when /(\w+) is at ([+-]?\d+),([+-]?\d+)/
                add( var($1), literal(-Vector[$2.to_i, $3.to_i]) )
              when /(\w+) is ([+-]?\d+),([+-]?\d+) from (\w+)/
                add( add(var($1), scale(var($4),-1)), literal(-Vector[$2.to_i, $3.to_i]) )
              when /(\w+) is between (\w+) and (\w+)/
                add( scale(var($1),2), scale(add(var($2),var($3)),-1) )
              end
          expr = resolve(expr, subst)
          # if this simplified to just a literal, then there are no unknowns to save
          next if(expr[0].empty?)
          # solve the first term and store result
          n,k = expr[0].first
          rest = [expr[0].reject{ _1 == n}, expr[1]]
          subst[n] = scale(rest, -1/k)
        }
      end

      def add(a,b)
        a_var, a_vec = a
        b_var, b_vec = b
        vars = a_var.merge(b_var) { |n, c1, c2| c1 + c2 }.reject{ _2.zero? }
        [vars, a_vec + b_vec]
      end

      def scale(a,k)
        [a[0].transform_values {_1 * k}, a[1]*k]
      end

      def resolve(expr, subst)
        vars, vec = expr
        result = literal(vec)
        vars.each { |name, k|
          term = 
            if(subst.key?(name))
              scale(resolve(subst[name], subst), k)
            else
              [{name => k}, Vector[0,0]]
            end
          result = add(result, term)
        }
        result
      end
  end
end
