require_relative 'player'
require_relative 'board'

class Game
  def initialize(player_1_class = HumanPlayer, player_2_class = HumanPlayer)
    @board = Board.new
    @players = [player_1_class.new, player_2_class.new]
    load_game?  
  end

  

end

