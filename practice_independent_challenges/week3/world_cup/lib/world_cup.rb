class WorldCup 
  attr_reader :year, :teams
  
  def initialize(year, teams)
    @year = year
    @teams = teams
  end

  def active_players_by_position(position)
    result = []
    @teams.each do |team|
      next if team.eliminated?
      team.players.each  do |player|
        result << player if player.position == position
      end
    end
    result
  end

  def all_players_by_position
    @teams.each do |team|
      team.players.each_with_object({}) do |player, h|
        require 'pry' ; binding.pry
        h[player.position] ||= []
        h[player.position] << player.name 

      end
    end
  end
end