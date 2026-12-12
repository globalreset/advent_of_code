# frozen_string_literal: true
module Year2026
  class Day08 < Solution
    def part_1
      password = data["Seed"]
      start = data["Password start"].to_i
      length = data["Password length"].to_i
      (0..).each { |i|
        i.downto(0).each { |j| password += password[(j+i)] }
        break if(password.size >= start+length)
      }
      password[start-1, length]
    end

    def part_2
      seed = data["Seed"]
      start = data["Password start"].to_i
      length = data["Password length"].to_i
      start += 100000000000000 
      p (0...length).map { |i| find_letter(seed, start - 1 + i) }.join
    end

    private
      # sample seed: abcde
      # Step 1, N=0: a (w:5,r:0)
      # Step 2, N=1: cb (w:6-7,r:2-1)
      # Step 3, N=2: edc (w:8-10,r:4-2)
      # Step 4, N=3: caed (w:11-14,r:6-3)
      # Step 5, N=4: ebcae (w:15-19,r:8-4)
      # Step 6, N=5: cdebca (w:20-25,r:10-5)
      # Step 7, N=6: accdebc (w:26-32,r:12-6)
      # Step 8, N=7: deaccdeb (w:33-40,r:14-7)
      # Step 9, N=8: bedeaccde (w:41-49,r:16-8)
      # w start: seed.size + N*(N+1)/2
      # r start: 2*N

      def find_letter(seed, position)
        return seed[position] if(position<seed.size)

        # find step to reach this position
        # must be faster way to calculate this
        step = 1
        start = seed.size
        while start+step <= position
          start += step
          step += 1
        end

        offset = position - start 
        src =  2*(step - 1) - offset

        return find_letter(seed, src)
      end

      def process_dataset(set)
        set.each_with_object({}) { |line,h| s = line.split(": "); h[s[0]] = s[1]}
      end
  end
end
