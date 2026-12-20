# frozen_string_literal: true

# Supplies shared account calculations and family-specific fragment namespaces.
module FamilySecrets
  def self.extended(family)
    { Red: family::RED_VALUE, Blue: family::BLUE_VALUE }.each do |name, value|
      fragment = Class.new do
        define_singleton_method(:code_fragment) { value }
      end
      family.const_set(name, fragment)
    end
  end

  def bank_number_part(secret_modifier)
    self::BANK_PART * secret_modifier % 10_000
  end
end

# Secret knowledge of the Zhang family.
class Zhang
  BANK_PART = 8_541
  RED_VALUE = 512
  BLUE_VALUE = 677

  extend FamilySecrets
end

# Secret knowledge of the Khan family.
class Khan
  BANK_PART = 4_142
  RED_VALUE = 148
  BLUE_VALUE = 875

  extend FamilySecrets
end

# Secret knowledge of the Garcia family.
class Garcia
  BANK_PART = 4_023
  RED_VALUE = 118
  BLUE_VALUE = 923

  extend FamilySecrets
end

# Combines the families' account information and code fragments.
module EstateExecutor
  FAMILIES = [Zhang, Khan, Garcia].freeze

  class << self
    def assemble_account_number(secret_modifier)
      FAMILIES.sum { |family| family.bank_number_part(secret_modifier) }
    end

    def assemble_code
      blue = FAMILIES.sum { |family| family::Blue.code_fragment }
      red = FAMILIES.sum { |family| family::Red.code_fragment }
      blue * red
    end
  end
end
