# frozen_string_literal: true

# Secret knowledge of the Zhang family:
class Zhang
  def self.bank_number_part(secret_modifier)
    zhang_part = 8_541
    zhang_part * secret_modifier % 10_000
  end

  class Red
    def self.code_fragment
      512
    end
  end

  class Blue
    def self.code_fragment
      677
    end
  end
end

# Secret knowledge of the Khan family:
class Khan
  def self.bank_number_part(secret_modifier)
    khan_part = 4_142
    khan_part * secret_modifier % 10_000
  end

  class Red
    def self.code_fragment
      148
    end
  end

  class Blue
    def self.code_fragment
      875
    end
  end
end

# Secret knowledge of the Garcia family:
class Garcia
  def self.bank_number_part(secret_modifier)
    garcia_part = 4_023
    garcia_part * secret_modifier % 10_000
  end

  class Red
    def self.code_fragment
      118
    end
  end

  class Blue
    def self.code_fragment
      923
    end
  end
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
