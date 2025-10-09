class User < ApplicationRecord
  has_many :posts
  
  # Helper methods instead of enum for now
  def constituent?
    role == "constituent"
  end
  
  def politician?
    role == "politician"
  end
  
  def admin?
    role == "admin"
  end
end