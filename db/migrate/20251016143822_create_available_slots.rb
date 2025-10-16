class CreateAvailableSlots < ActiveRecord::Migration[8.0]
  def change
    create_table :available_slots do |t|
      t.references :veterinarian, null: false, foreign_key: { to_table: :users }
      t.integer :day_of_week
      t.time :start_time
      t.time :end_time

      t.timestamps
    end
  end
end
