class AddVotingDistrictToPosts < ActiveRecord::Migration[8.0]
  def change
    add_column :posts, :voting_district, :string
  end
end
