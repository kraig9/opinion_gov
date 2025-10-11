class Post < ApplicationRecord
  belongs_to :user # The politician
  # Add voting_district attribute
  # attr_accessor :voting_district # Not needed, handled by ActiveRecord after migration

  enum :government_level, {
    national: 0,
    state: 1,
    county: 2,
    local: 3
  }

  scope :by_location, ->(state: nil, county: nil, city: nil) do
    rel = self
    if state.present?
      s = state.to_s.strip.downcase
      rel = rel.where("LOWER(state) LIKE ?", "%#{s}%")
    end
    if county.present?
      c = county.to_s.strip.downcase
      rel = rel.where("LOWER(county) LIKE ?", "%#{c}%")
    end
    if city.present?
      ci = city.to_s.strip.downcase
      rel = rel.where("LOWER(city) LIKE ?", "%#{ci}%")
    end
    rel
  end
end
