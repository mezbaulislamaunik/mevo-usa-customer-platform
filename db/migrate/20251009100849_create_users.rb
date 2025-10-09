class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users, id: :uuid do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :username, null: false
      t.string :password
      t.uuid :client_id, null: false
      t.uuid :role_id, null: false
      t.boolean :is_active, default: true, null: false
      t.boolean :is_mevo_user, default: false, null: false

      t.timestamps
    end

    add_index :users, :client_id
    add_index :users, :role_id
    add_index :users, :email, unique: true
    add_index :users, :username, unique: true

    add_foreign_key :users, :client_infos, column: :client_id
    add_foreign_key :users, :roles, column: :role_id
  end
end
