require 'benchmark'

integers = (1..100).to_a
strings = integers.map(&:to_s)
symbols = strings.map(&:to_sym)
key_sets = { 'Integer' => integers, 'String' => strings, 'Symbol' => symbols }

puts RUBY_DESCRIPTION

Benchmark.bmbm(8) do |bench|
  key_sets.each do |label, keys|
    hash = keys.to_h { |key| [key, true] }
    bench.report(label) do
      100_000.times do
        keys.each { |key| hash[key] }
      end
    end
  end
end