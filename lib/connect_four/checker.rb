module Checker
  def check_winner?(grids)
    return true if check_vertical?(grids)
    return true if check_horizontal?(grids)
    return true if check_diaonal?(grids)

    false
  end

  private

  def check_vertical?(grids)
    grids.each_value do |column|
      if column.each_cons(4).any?(%w[red red red red]) || column.each_cons(4).any?(%w[yellow yellow yellow yellow])
        return true
      end
    end

    false
  end

  def check_horizontal?(grid)
    row = 0
    column_offset = 0

    base = 65 + column_offset

    24.times do |n|
      row = 0 if row == 6
      column_offset += 1 if n != 0 && (n % 6).zero?

      a = grid[(base + column_offset).chr.to_sym][row]
      b = grid[(base + 1 + column_offset).chr.to_sym][row]
      c = grid[(base + 2 + column_offset).chr.to_sym][row]
      d = grid[(base + 3 + column_offset).chr.to_sym][row]

      return true if [a, b, c, d].uniq.size == 1 && [a, b, c, d].all?

      row += 1
    end

    false
  end

  def check_diaonal?(grid)
    return true if check_bottom_left_top_right?(grid)
    return true if check_bottom_right_top_left?(grid)

    false
  end

  def check_bottom_left_top_right?(grid)
    row = 0
    column_offset = 0

    base = 65 + column_offset

    12.times do |n|
      row = 0 if row == 3
      column_offset += 1 if n != 0 && (n % 3).zero?

      a = grid[(base + column_offset).chr.to_sym][row]
      b = grid[(base + 1 + column_offset).chr.to_sym][row + 1]
      c = grid[(base + 2 + column_offset).chr.to_sym][row + 2]
      d = grid[(base + 3 + column_offset).chr.to_sym][row + 3]

      return true if [a, b, c, d].uniq.size == 1 && [a, b, c, d].all?

      row += 1
    end

    false
  end

  def check_bottom_right_top_left?(grid)
    row = 5
    column_offset = 0

    base = 65 + column_offset

    12.times do |n|
      row = 5 if row == 2
      column_offset += 1 if n != 0 && (n % 3).zero?

      a = grid[(base + column_offset).chr.to_sym][row]
      b = grid[(base + 1 + column_offset).chr.to_sym][row - 1]
      c = grid[(base + 2 + column_offset).chr.to_sym][row - 2]
      d = grid[(base + 3 + column_offset).chr.to_sym][row - 3]

      return true if [a, b, c, d].uniq.size == 1 && [a, b, c, d].all?

      row -= 1
    end

    false
  end
end
