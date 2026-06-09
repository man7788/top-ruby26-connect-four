require_relative '../lib/connect_four'
require_relative '../lib/connect_four/grid'

describe ConnectFour do
  describe '#start_game' do
    context 'when game over condition is true' do
      subject(:game_start) { described_class.new }

      before do
        allow(game_start).to receive(:play_next_round)
        allow(game_start).to receive(:game_over?).and_return(true)
        allow(game_start).to receive(:puts)
      end

      it 'stops while loop and display result' do
        expect(game_start).to receive(:display_result).once
        game_start.start_game
      end
    end

    context 'when game over condition is false' do
      subject(:game_start) { described_class.new }

      before do
        allow(game_start).to receive(:play_next_round)
        allow(game_start).to receive(:game_over?).and_return(false, false, true)
        allow(game_start).to receive(:puts)
      end

      it 'calls game_over? 3 times' do
        expect(game_start).to receive(:game_over?).exactly(3).times
        game_start.start_game
      end
    end
  end

  describe '#play_next_round' do
    let(:grid_next) { instance_double(Grid) }
    subject(:game_next) { described_class.new(grid_next) }

    before do
      allow(game_next).to receive(:gets).and_return('A')
      allow(grid_next).to receive(:drop_token).and_return([])
      allow(game_next).to receive(:puts)
    end

    it 'stops while loop and increment count' do
      game_next.play_next_round

      expect(game_next.count).to eq(1)
    end

    it 'stops while loop and turn player' do
      game_next.play_next_round

      expect(game_next.player).to eq('yellow')
    end
  end

  describe '#turn_player' do
    subject(:game_turn) { described_class.new }

    it 'returns "yellow" if player is "red"' do
      player = game_turn.turn_player

      expect(player).to eq('yellow')
    end

    it 'returns "red" if player is "yelllow"' do
      game_turn.instance_variable_set(:@player, 'yellow')
      player = game_turn.turn_player

      expect(player).to eq('red')
    end
  end

  describe '#game_over?' do
    subject(:game_end) { described_class.new }

    context 'when there is a winner' do
      before do
        allow(game_end).to receive(:check_winner?).and_return(true)
      end

      it 'return true' do
        result = game_end.game_over?

        expect(result).to be true
      end
    end

    context 'when there is a no winner and count is 42' do
      before do
        allow(game_end).to receive(:check_winner?).and_return(false)
      end

      it 'return true' do
        game_end.instance_variable_set(:@count, 42)
        result = game_end.game_over?

        expect(result).to be true
      end
    end

    context 'when there is a no winner and count is not 42' do
      before do
        allow(game_end).to receive(:check_winner?).and_return(false)
      end

      it 'return true' do
        result = game_end.game_over?

        expect(result).to be false
      end
    end
  end
end
