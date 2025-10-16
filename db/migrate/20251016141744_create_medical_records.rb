class CreateMedicalRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :medical_records do |t|
      t.references :pet, null: false, foreign_key: true
      t.references :veterinarian, null: false, foreign_key: { to_table: :users }
      t.datetime :visit_date
      t.text :diagnosis
      t.text :treatment
      t.text :prescription

      t.timestamps
    end
  end
end
