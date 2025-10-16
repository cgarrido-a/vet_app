class AddRutToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :rut, :string
    add_index :users, :rut, unique: true
  end
end
