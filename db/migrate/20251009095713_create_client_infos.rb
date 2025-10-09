class CreateClientInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :client_infos, id: :uuid do |t|
      t.string :client_name, null: false
      t.text   :description

      t.timestamps
    end

    add_index :client_infos, :client_name
  end
end
