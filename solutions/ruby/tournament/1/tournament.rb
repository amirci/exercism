module Tournament
  HEADER = "Team                           | MP |  W |  D |  L |  P\n"
  ROW_FORMAT = "%-30s | %2d | %2d | %2d | %2d | %2d\n"
  POINTS = { "win" => 3, "draw" => 1, "loss" => 0 }
  OPPONENT_RESULT = { "win" => "loss", "draw" => "draw", "loss" => "win" }

  def self.tally(data)
    results = Hash.new { |teams, team| teams[team] = [] }

    data.each_line do |line|
      next if line.strip.empty?

      home, away, result = line.chomp.split(";")
      results[home] << result
      results[away] << OPPONENT_RESULT[result]
    end

    rows = results.map do |team, outcomes|
      wins = outcomes.count("win")
      draws = outcomes.count("draw")
      losses = outcomes.count("loss")
      [team, outcomes.size, wins, draws, losses, wins * POINTS["win"] + draws * POINTS["draw"]]
    end

    HEADER + rows.sort_by { |team, _, _, _, _, points| [-points, team] }
                  .map { |row| ROW_FORMAT % row }
                  .join
  end
end
