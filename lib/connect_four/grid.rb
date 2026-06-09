class Grid
  attr_reader :grids

  def initialize
    @grids = generate_grids
  end

  def drop_token(column, color)
    grids[column.to_sym].push(color) if grids[column.to_sym].length < 6
  end

  private

  def generate_grids
    grids = {}

    7.times do |n|
      grids[(65 + n).chr.to_sym] = []
    end

    grids
  end
end
