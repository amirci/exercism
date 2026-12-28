# frozen_string_literal: true

##
# Brackets implementation
#
module Brackets
  OPENERS = { '(' => ')', '[' => ']', '{' => '}' }.freeze
  CLOSERS = OPENERS.values.freeze
  private_constant :OPENERS, :CLOSERS

  def self.paired?(text)
    text.each_char.reduce([], &method(:pair_next)) == []
  end

  def self.pair_next(expected_closers, character)
    return unless expected_closers

    case character
    when *OPENERS.keys
      expected_closers.push(OPENERS.fetch(character))
    when *CLOSERS
      expected_closers.pop == character ? expected_closers : nil
    else
      expected_closers
    end
  end
  private_class_method :pair_next
end
