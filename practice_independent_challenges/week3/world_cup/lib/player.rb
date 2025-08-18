class Player
  attr :name, :position

  def initialize(data) 
    @name = data[:name]
    @position = data[:position]
  end
end