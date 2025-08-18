require './lib/world_cup'
require './lib/team'
require './lib/player'

describe WorldCup do 
  before do 
      @france = Team.new("France")
      @mbappe = Player.new({name: "Kylian Mbappe", position: "forward"})    
      @pogba = Player.new({name: "Paul Pogba", position: "midfielder"})   
      
      @france.add_player(@mbappe)    
      @france.add_player(@pogba)    
      
      @croatia = Team.new("Croatia")    
      @modric = Player.new({name: "Luka Modric", position: "midfielder"})    
      @vida = Player.new({name: "Domagoj Vida", position: "defender"})    
      
      @croatia.add_player(@modric)    
      @croatia.add_player(@vida)    
      
      @world_cup = WorldCup.new(2018, [@croatia, @france])      
  end

  describe 'initialize' do 
    it "exists and has attributes" do        
      expect(@world_cup.year).to eq(2018)
      expect(@world_cup.teams).to eq([@croatia, @france])
    end
  end

  describe 'instance methods' do 
    it '#active_players_by_position' do 
      expect(@world_cup.active_players_by_position("midfielder")).to eq([@modric, @pogba])
      
      @croatia.eliminate 
      
      expect(@world_cup.active_players_by_position("midfielder")).to eq([@pogba])
    end

    it '#all_players_by_position' do 
      expect(@world_cup.all_players_by_position).to eq(
                                                      {
                                                        "forward" => [@mbappe],
                                                        "midfielder" => [@modric, @pogba],
                                                        "defender" => [@vida]
                                                      }
      )

    end
  end
end

