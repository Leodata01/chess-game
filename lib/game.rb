require_relative 'player'
require_relative 'board'

class Game
  def initialize(player_1_class = HumanPlayer, player_2_class = HumanPlayer)
    @board = Board.new
    @players = [player_1_class.new, player_2_class.new]
    load_game?  
  end

  def load_game
    puts "you are loading the game"
  end

  def play 
    puts "you are playing "
  end

  private 

  def load_game?
    puts 'Write "load" if you want to load a game else "next"'
    loop do 
      answer = gets.chomp
      p answer
      return load_game if answer == 'load' 
      return if answer == 'next'
      puts 'Wrong input try again ("load" or "next")'
    end
  end

  

end

