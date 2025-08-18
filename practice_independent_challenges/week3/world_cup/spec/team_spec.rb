require './lib/team'
require './lib/player'

describe Team do
  before do 
    @team = Team.new("France")
  end

  describe "initialize" do
    it "exists and has attributes" do 
      expect(@team = Team.new("France")).to be_a Team
      expect(@team.country).to eq("France")
    end
  end
  
  describe "instance methods" do
    it "#eliminated?" do 
    expect(@team.eliminated?).to be false
    
    @team.eliminate
    
    expect(@team.eliminated?).to be true
    end
  
    it 'add_player' do 
      expect(@team.players).to eq( [] )
      mbappe = Player.new({name: "Kylian Mbappe", position: "forward"})
      pogba = Player.new({name: "Paul Pogba", position: "midfielder"})    
      
        
      @team.add_player(mbappe)
      @team.add_player(pogba)    
      
      expect(@team.players).to eq( [ mbappe, pogba ] )
      
    end
    
    it '#players_by_position' do
      mbappe = Player.new({name: "Kylian Mbappe", position: "forward"})
      pogba = Player.new({name: "Paul Pogba", position: "midfielder"})  
      luka = Player.new({name: "Luka Modric", position: "midfielder"})
      annie = Player.new({name: "Annie Brunner", position: "defender"})

      
      @team.add_player(mbappe)
      @team.add_player(pogba)   
      @team.add_player(luka)   
      @team.add_player(annie)   

      expect(@team.players_by_position("midfielder")).to eq( [pogba, luka] )
      expect(@team.players_by_position("forward")).to eq( [mbappe] )
      expect(@team.players_by_position("defender")).to eq( [annie] )
    end
  end
end


