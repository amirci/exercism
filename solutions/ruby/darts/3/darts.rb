# frozen_string_literal: true

# Calculates the score for a dart's position on the target.
class Darts
  def initialize(x_coordinate, y_coordinate)
    @distance = Math.hypot(x_coordinate, y_coordinate)
  end

  def score
    case @distance
    when ..1 then 10
    when ..5 then 5
    when ..10 then 1
    else 0
    end
  end
end
