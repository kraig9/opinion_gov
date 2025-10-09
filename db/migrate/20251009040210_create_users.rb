class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.string :role
      t.string :state
      t.string :county
      t.string :city
      t.string :voting_district

      t.timestamps
    end
  end
end
