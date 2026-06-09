require_relative '../../lib/connect_four/grid'

describe Grid do
  context 'when Grid is initialized' do
    subject(:grid) { described_class.new }

    it 'creates 7 columns of grids' do
      columns = grid.grids

      expect(columns.size).to eq(7)
    end

    it 'creates grids with hash keys from A to G' do
      ord_64_sum = (64 * (64 + 1)) / 2
      ord_71_sum = (71 * (71 + 1)) / 2
      ord_65_71_sum = ord_71_sum - ord_64_sum

      columns = grid.grids
      columns_keys_ord = columns.keys.map { |char| char.to_s.ord.to_i }
      columns_keys_sum = columns_keys_ord.sum

      expect(columns_keys_sum).to eq(ord_65_71_sum)
    end
  end

  describe '#drop_token' do
    context 'when player drops a token in a column' do
      subject(:grid_drop) { described_class.new }

      it 'pushes a color name in the column array' do
        color = 'red'
        column = :A
        grid_drop.drop_token(column, color)

        expect(grid_drop.grids[column].last).to eq(color)
      end

      it 'returns nil if column has 6 tokens' do
        color = 'red'
        column = :A

        6.times do
          grid_drop.grids[column].push('item')
        end

        result = grid_drop.drop_token(column, color)

        expect(result).to be nil
      end
    end
  end
end
