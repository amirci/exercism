# Tallies match results and formats the competition standings.
module Tournament
  HEADER_FORMAT = "%-30s | %2s | %2s | %2s | %2s | %2s\n".freeze
  HEADER = format(HEADER_FORMAT, *%w[Team MP W D L P]).freeze
  ROW_FORMAT = "%-30s | %2d | %2d | %2d | %2d | %2d\n".freeze
  POINTS = { 'win' => 3, 'draw' => 1, 'loss' => 0 }.freeze
  OPPONENT_RESULT = { 'win' => 'loss', 'draw' => 'draw', 'loss' => 'win' }.freeze

  TeamStats = Data.define(:played, :wins, :draws, :losses, :points) do
    def record(outcome)
      with(
        played: played + 1,
        wins: wins + (outcome == 'win' ? 1 : 0),
        draws: draws + (outcome == 'draw' ? 1 : 0),
        losses: losses + (outcome == 'loss' ? 1 : 0),
        points: points + POINTS.fetch(outcome)
      )
    end
  end

  def self.tally(data)
    rows = data.each_line
               .reject { |line| line.strip.empty? }
               .map { |line| line.chomp.split(';') }
               .each_with_object(build_team_stats, &method(:record_match))
               .sort_by(&method(:standing_order))
               .map(&method(:format_row))

    HEADER + rows.join
  end

  def self.standing_order((team, stats))
    [-stats.points, team]
  end
  private_class_method :standing_order

  def self.format_row((team, stats))
    format(ROW_FORMAT, team, stats.played, stats.wins, stats.draws, stats.losses, stats.points)
  end
  private_class_method :format_row

  def self.record_match((home, away, result), stats)
    stats[home] = stats[home].record(result)
    stats[away] = stats[away].record(OPPONENT_RESULT.fetch(result))
  end

  private_class_method :record_match

  def self.build_team_stats
    Hash.new { |table, team| table[team] = TeamStats.new(0, 0, 0, 0, 0) }
  end

  private_class_method :build_team_stats
end
