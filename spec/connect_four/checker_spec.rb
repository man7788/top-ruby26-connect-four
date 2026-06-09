require_relative '../../lib/connect_four/checker'

RSpec.configure do |c|
  c.include Checker
end

describe Checker do
  describe '#winner?' do
    it 'returns false if no winner' do
      grid = { A: [], B: [], C: [], D: %w[yellow], E: %w[red red], F: [], G: [] }

      expect(check_winner?(grid)).to be false
    end

    context 'check vertical winner' do
      it 'returns true if four reds in a column' do
        grid = { A: [], B: [], C: [], D: %w[yellow yellow red red red red], E: [], F: [], G: [] }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if four yellows in a column' do
        grid = { A: [], B: [], C: [], D: %w[red red yellow yellow yellow yellow], E: [], F: [], G: [] }

        expect(check_winner?(grid)).to be true
      end
    end

    context 'check horizontal winner' do
      it 'returns true if four reds in a row' do
        grid = { A: [], B: [], C: %w[yellow red], D: %w[yellow red], E: %w[yellow red], F: %w[red red],
                 G: [] }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if four reds in a row' do
        grid = { A: [], B: [], C: %w[red yellow], D: %w[red yellow], E: %w[red yellow], F: %w[yellow yellow],
                 G: [] }

        expect(check_winner?(grid)).to be true
      end
    end

    context 'check diagonal winner' do
      context 'when diagonal bottom-left top-right' do
        it 'returns true if four reds in diagonal' do
          grid = { A: [], B: [], C: %w[red], D: %w[yellow red], E: %w[yellow yellow red], F: %w[yellow yellow yellow red],
                   G: [] }

          expect(check_winner?(grid)).to be true
        end

        it 'returns true if four yellows in diagonal' do
          grid = { A: [], B: [], C: %w[yellow], D: %w[red yellow], E: %w[red yellow yellow], F: %w[red yellow yellow yellow],
                   G: [] }

          expect(check_winner?(grid)).to be true
        end
      end

      context 'when diagonal bottom-right top-left' do
        it 'returns true if four reds in diagonal' do
          grid = { A: [], B: [], C: %w[yellow yellow yellow red], D: %w[yellow yellow red], E: %w[yellow red], F: %w[red],
                   G: [] }

          expect(check_winner?(grid)).to be true
        end

        it 'returns true if four yellows in diagonal' do
          grid = { A: [], B: [], C: %w[red red red yellow], D: %w[red red yellow], E: %w[red yellow], F: %w[yellow],
                   G: [] }

          expect(check_winner?(grid)).to be true
        end
      end
    end
  end
end
