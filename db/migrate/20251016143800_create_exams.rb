class CreateExams < ActiveRecord::Migration[8.0]
  def change
    create_table :exams do |t|
      t.references :medical_record, null: false, foreign_key: true
      t.string :exam_type
      t.date :exam_date
      t.text :results
      t.string :file_url

      t.timestamps
    end
  end
end
