class CreateAppointments < ActiveRecord::Migration[8.0]
  def change
    create_table :appointments do |t|
      t.references :pet, null: false, foreign_key: true
      t.references :veterinarian, null: false, foreign_key: { to_table: :users }
      t.datetime :scheduled_at
      t.integer :status
      t.text :notes

      t.timestamps
    end
  end
end
