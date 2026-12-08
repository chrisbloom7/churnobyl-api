# frozen_string_literal: true

module Gender
  HEADINGS = %w[1D6 RESULT].freeze
  TABLE = {
    1..2 => 'male',
    3..5 => 'female',
    6 => 'gender-fluid or agender'
  }.freeze
end
