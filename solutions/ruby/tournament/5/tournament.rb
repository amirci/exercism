# frozen_string_literal: true

##
# Tallies match results and formats the competition standings.
module Tournament
  HEADER_FORMAT = "%-30s | %2s | %2s | %2s | %2s | %2s\n"
  HEADER = format(HEADER_FORMAT, *%w[Team MP W D L P]).freeze
  ROW_FORMAT = "%-30s | %2d | %2d | %2d | %2d | %2d\n"
  POINTS = { 'win' => 3, 'draw' => 1, 'loss' => 0 }.freeze

  TeamStats = Data.define(:played, :wins, :draws, :losses, :points) do
    def win
      with(played: played + 1, wins: wins + 1, points: points + POINTS.fetch('win'))
    end

    def loss
      with(played: played + 1, losses: losses + 1, points: points + POINTS.fetch('loss'))
    end

    def draw
      with(played: played + 1, draws: draws + 1, points: points + POINTS.fetch('draw'))
    end
  end

  def self.tally(data)
    data.each_line
        .reject(&method(:blank_line?))
        .map(&method(:split_by_semicolon))
        .each_with_object(build_team_stats, &method(:record_match))
        .sort_by(&method(:standing_order))
        .map(&method(:format_row))
        .unshift(HEADER)
        .join
  end

  def self.standing_order((team, stats))
    [-stats.points, team]
  end
  private_class_method :standing_order

  def self.blank_line?(line)
    line.strip.empty?
  end
  private_class_method :blank_line?

  def self.split_by_semicolon(line)
    line.chomp.split(';')
  end
  private_class_method :split_by_semicolon

  def self.format_row((team, stats))
    format(ROW_FORMAT, team, stats.played, stats.wins, stats.draws, stats.losses, stats.points)
  end
  private_class_method :format_row

  def self.record_match((home, away, result), stats)
    home_result, away_result = result_methods(result)
    stats[home] = stats[home].public_send(home_result)
    stats[away] = stats[away].public_send(away_result)
  end

  private_class_method :record_match

  def self.result_methods(result)
    case result
    in 'win' then %i[win loss]
    in 'draw' then %i[draw draw]
    in 'loss' then %i[loss win]
    end
  end
  private_class_method :result_methods

  def self.build_team_stats
    Hash.new { |table, team| table[team] = TeamStats.new(0, 0, 0, 0, 0) }
  end

  private_class_method :build_team_stats
end
