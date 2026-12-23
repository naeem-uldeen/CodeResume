class Tournament
  ROW_FORMAT = '%-30s | %2s | %2s | %2s | %2s | %2s'.freeze
  HEADER = format(ROW_FORMAT, *%w[Team MP W D L P]).freeze
  POINTS_PER_OUTCOME = { win: 3, draw: 1, loss: 0 }.freeze

  TeamRecord = Struct.new(:team_name, :matches_played, :wins, :draws, :losses, :points) do
    def self.blank(team_name)
      new(team_name, 0, 0, 0, 0, 0)
    end

    def record_outcome(outcome)
      self.matches_played += 1
      self.points         += POINTS_PER_OUTCOME[outcome]
      case outcome
      when :win  then self.wins   += 1
      when :draw then self.draws  += 1
      when :loss then self.losses += 1
      end
    end

    def to_s
      format(ROW_FORMAT, *to_a)
    end
  end

  RESULT_TO_OUTCOMES = {
    "win"  => [:win,  :loss],
    "loss" => [:loss, :win],
    "draw" => [:draw, :draw]
  }.freeze

  def self.tally(input)
    new(input).scoreboard
  end

  def initialize(input)
    @team_records = Hash.new { |records, team_name| records[team_name] = TeamRecord.blank(team_name) }
    parse_match_results(input)
  end

  def scoreboard
    ranked_teams.map(&:to_s).unshift(HEADER).join("\n") + "\n"
  end

  private

  def parse_match_results(input)
    input.each_line
         .lazy
         .map(&method(:split_match))
         .filter_map(&method(:resolve_outcomes))
         .each(&method(:record_match))
  end

  def split_match(line)
    line.strip.split(";")
  end

  def resolve_outcomes((home_team, away_team, result))
    RESULT_TO_OUTCOMES[result]&.then { |outcomes| [home_team, away_team, *outcomes] }
  end

  def record_match((home_team, away_team, home_outcome, away_outcome))
    @team_records[home_team].record_outcome(home_outcome)
    @team_records[away_team].record_outcome(away_outcome)
  end

  def ranked_teams
    @team_records.values.sort_by { |team| [-team.points, team.team_name] }
  end
end
