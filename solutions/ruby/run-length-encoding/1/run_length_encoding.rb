# frozen_string_literal: true

class RunLengthEncoding
  def self.encode(input)
    input.chars.chunk(&:itself).map do |character, run|
      count = run.length
      "#{count > 1 ? count : ''}#{character}"
    end.join
  end

  def self.decode(input)
    input.scan(/(\d*)(.)/m).map do |count, character|
      character * (count.empty? ? 1 : count.to_i)
    end.join
  end
end
