class AddGovernmentLevelAndLocationToPosts < ActiveRecord::Migration[8.0]
  def change
    add_column :posts, :government_level, :integer
    add_column :posts, :state, :string
    add_column :posts, :county, :string
    add_column :posts, :city, :string
  end
end
