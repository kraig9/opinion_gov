class Post < ApplicationRecord
  belongs_to :user # The politician
  
  enum :government_level, {
    national: 0,
    state: 1,
    county: 2,
    local: 3
  }
  
  scope :by_location, ->(state: nil, county: nil, city: nil) {
    scope = all
    scope = scope.where(state: state) if state.present?
    scope = scope.where(county: county) if county.present?
    scope = scope.where(city: city) if city.present?
    scope
  }
end