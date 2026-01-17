sentence = "ruby is easy and ruby is fun"

words = sentence.split

frequency = {}

words.each do |word|
  if frequency.key?(word)
    frequency[word] += 1
  else
    frequency[word] = 1
  end
end

puts frequency