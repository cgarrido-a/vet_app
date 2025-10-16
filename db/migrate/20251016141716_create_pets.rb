class CreatePets < ActiveRecord::Migration[8.0]
  def change
    create_table :pets do |t|
      t.string :name
      t.string :species
      t.string :breed
      t.date :birth_date
      t.decimal :weight
      t.references :owner, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
