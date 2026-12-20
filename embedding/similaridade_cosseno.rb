#!/usr/bin/env ruby

def cosine_similarity(vec_a, vec_b)
  raise ArgumentError, "Vetores devem ter o mesmo tamanho" unless vec_a.size == vec_b.size

  dot_product = vec_a.zip(vec_b).sum { |a, b| a * b }

  magnitude_a = Math.sqrt(vec_a.sum { |x| x**2 })
  magnitude_b = Math.sqrt(vec_b.sum { |x| x**2 })

  return 0.0 if magnitude_a.zero? || magnitude_b.zero?

  dot_product / (magnitude_a * magnitude_b)
end


if __FILE__ == $PROGRAM_NAME
  v1 = [1.0, 2.0, 3.0]
  v2 = [1.0, 2.0, 3.0]
  v3 = [3.0, -2.0, 1.0]

  puts cosine_similarity(v1, v2)
  # => 1.0

  puts cosine_similarity(v1, v3)
  # => 0.2857142857142857
end
