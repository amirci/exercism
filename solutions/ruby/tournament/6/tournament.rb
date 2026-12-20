# frozen_string_literal: true

##
# Tallies match results and formats the competition standings.
module Tournament
  ROW_FORMAT = "%-30s | %2s | %2s | %2s | %2s | %2s\n"
  HEADER = format(ROW_FORMAT, *%w[Team MP W D L P]).freeze
  POINTS = { win: 3, draw: 1, loss: 0 }.freeze
  COUNTERS = { win: :wins, draw: :draws, loss: :losses }.freeze

  TeamStats = Data.define(:played, :wins, :draws, :losses, :points) do
    def record_outcome(outcome)
      counter = COUNTERS.fetch(outcome)

      with(
        played: played + 1,
        counter => public_send(counter) + 1,
        points: points + POINTS.fetch(outcome)
      )
    end
  end

  class << self
    def tally(data)
      data.each_line
          .filter_map(&method(:parse_match_unless_empty))
          .each_with_object(empty_team_stats, &method(:record_match))
          .sort_by(&method(:standing_order))
          .map(&method(:format_row))
          .unshift(HEADER)
          .join
    end

    private

    def standing_order((team, stats))
      [-stats.points, team]
    end

    def parse_match_unless_empty(line)
      return if line.strip.empty?

      line.chomp.split(';')
    end

    def format_row((team, stats))
      format(ROW_FORMAT, team, stats.played, stats.wins, stats.draws, stats.losses, stats.points)
    end

    def record_match((home, away, result), stats)
      home_result, away_result = result_outcomes(result)
      stats[home] = stats[home].record_outcome(home_result)
      stats[away] = stats[away].record_outcome(away_result)
    end

    def result_outcomes(result)
      case result
      in 'win' then %i[win loss]
      in 'draw' then %i[draw draw]
      in 'loss' then %i[loss win]
      end
    end

    def empty_team_stats
      Hash.new { |table, team| table[team] = TeamStats.new(0, 0, 0, 0, 0) }
    end
  end
end
