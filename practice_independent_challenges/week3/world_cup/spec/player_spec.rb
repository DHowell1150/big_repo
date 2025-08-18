require './lib/player'

describe Player do
  describe "initialize" do
    it "exists" do 
      expect(player = Player.new({name: "Luka Modric", position: "midfielder"})).to be_a Player
      expect(player.name).to eq("Luka Modric")
      expect(player.position).to eq("midfielder")
    end
  end
end