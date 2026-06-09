require_relative 'connect_four/grid'
require_relative 'connect_four/checker'

class ConnectFour
  include Checker

  attr_accessor :grid, :player, :count

  def initialize(grid = Grid.new)
    @grid = grid
    @player = 'red'
    @count = 0
  end

  def start_game
    keep_going = true

    while keep_going
      play_next_round
      keep_going = false if game_over?
    end

    display_result
  end

  def play_next_round
    keep_going = true

    while keep_going
      puts "#{player}:"
      input = gets.chomp.upcase
      keep_going = false if grid.drop_token(input, player)
    end

    self.player = turn_player
    self.count += 1
  end

  def turn_player
    player == 'red' ? 'yellow' : 'red'
  end

  def game_over?
    return true if check_winner?(grid.grids) || count == 42

    false
  end

  private

  def display_result
    if count == 42
      puts 'Draw'
    else
      puts "Winner: #{turn_player}"
    end
  end
end
