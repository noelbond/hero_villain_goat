class Politician < ApplicationRecord
  validates :display_name, presence: true, length: { maximum: 200 }
  validates :slug, presence: true, uniqueness: true, length: { maximum: 255 }

  validates :party, length: { maximum: 50 }, allow_nil: true
  validates :state, length: { is: 2 }, allow_nil: true
  validates :district, length: { maximum: 2 }, allow_nil: true

  validates :office_type,
            inclusion: { in: %w[house senate president unknown] },
            allow_nil: true
end
