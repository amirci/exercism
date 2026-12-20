# frozen_string_literal: true

# Secret knowledge of the Zhang family:
class Zhang
  def self.bank_number_part(secret_modifier)
    8_541 * secret_modifier % 10_000
  end

  # Provides the family's red code fragment.
  class Red
    def self.code_fragment
      512
    end
  end

  # Provides the family's blue code fragment.
  class Blue
    def self.code_fragment
      677
    end
  end
end

# Secret knowledge of the Khan family:
class Khan
  def self.bank_number_part(secret_modifier)
    4_142 * secret_modifier % 10_000
  end

  # Provides the family's red code fragment.
  class Red
    def self.code_fragment
      148
    end
  end

  # Provides the family's blue code fragment.
  class Blue
    def self.code_fragment
      875
    end
  end
end

# Secret knowledge of the Garcia family:
class Garcia
  def self.bank_number_part(secret_modifier)
    4_023 * secret_modifier % 10_000
  end

  # Provides the family's red code fragment.
  class Red
    def self.code_fragment
      118
    end
  end

  # Provides the family's blue code fragment.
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
