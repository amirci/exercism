# frozen_string_literal: true

##
# Brackets implementation
#
module Brackets
  OPENERS = { '(' => ')', '[' => ']', '{' => '}' }.freeze
  CLOSERS = OPENERS.values.freeze
  private_constant :OPENERS, :CLOSERS

  def self.paired?(text)
    expected_closers = []

    text.each_char do |character|
      if OPENERS.key?(character)
        expected_closers.push(OPENERS.fetch(character))
      elsif CLOSERS.include?(character)
        return false unless expected_closers.pop == character
      end
    end

    expected_closers.empty?
  end
end
