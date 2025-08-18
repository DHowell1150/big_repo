class Team
  attr :country, :players, :eliminated

  def initialize(country)
    @country = country
    @players = []
    @eliminated = false
  end

  def eliminated?
    @eliminated
  end

  def eliminate
    @eliminated = true
  end

  def add_player(player)
    @players << player
  end

  def players_by_position(position)
    @players.each_with_object([]) do |player, arr|
      arr << player if player.position == position
    end
  end
end