# frozen_string_literal: true

module BalancedOrigin
  HEADINGS = %w[1D6 RESULT].freeze
  TABLE = {
    1..2 => 'Earther',
    3..4 => 'Martian',
    5..6 => 'Belter'
  }.freeze
end
