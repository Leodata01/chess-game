require_relative 'player'
require_relative 'board'

class Game
  def initialize(player_1_class = HumanPlayer, player_2_class = HumanPlayer)
    load_game?
    @board = Board.new
    @players = [player_1_class.new("Whites"), player_2_class.new("Blacks")]
    @current_player_id = 0
  end

  def load_game
    puts "you are loading the game"
  end

  def play 
    print_board 
    loop do 
      play_position(current_player)
      if @board.win?
        puts "#{current_player.color} wins!"
      end

      switch_current_player!
    end
  end

  private
  def current_player
    @players[@current_player_id]
  end

  def play_position(current_player)
    loop do 
      position = current_player.choose_position
      if @board.position_available?(position)
        @board.write_move(position)
        return
      end
      puts 'Wrong position try again!'
    end

  end

  def switch_current_player!
    @current_player_id = other_player_id
  end

  def other_player_id
    1 - @current_player_id
  end

  def print_board
    @board.print_board
  end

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

