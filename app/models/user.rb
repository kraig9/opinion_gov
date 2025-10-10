class User < ApplicationRecord
  has_many :sessions, dependent: :destroy
  has_secure_password validations: false # enable once passwords present for all users

  # Normalize email consistently
  if respond_to?(:normalizes)
    normalizes :email, with: ->(e) { e.to_s.strip.downcase }
  end

  # TODO: add validations once data is migrated
  # validates :email, presence: true, uniqueness: true
end
