class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    if table_exists?(:users)
      # Existing users table detected — add auth fields if missing
      add_column :users, :password_digest, :string unless column_exists?(:users, :password_digest)
      add_index :users, :email, unique: true unless index_exists?(:users, :email)
    else
      # Fresh install — create users table with auth fields
      create_table :users do |t|
        t.string :email, null: false
        t.string :password_digest # allow null initially to support seed/bootstrap
        t.timestamps
      end
      add_index :users, :email, unique: true
    end
  end
end
