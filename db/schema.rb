# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_10_16_231050) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "appointments", force: :cascade do |t|
    t.bigint "pet_id", null: false
    t.bigint "veterinarian_id", null: false
    t.datetime "scheduled_at"
    t.integer "status"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pet_id"], name: "index_appointments_on_pet_id"
    t.index ["veterinarian_id"], name: "index_appointments_on_veterinarian_id"
  end

  create_table "available_slots", force: :cascade do |t|
    t.bigint "veterinarian_id", null: false
    t.integer "day_of_week"
    t.time "start_time"
    t.time "end_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["veterinarian_id"], name: "index_available_slots_on_veterinarian_id"
  end

  create_table "exams", force: :cascade do |t|
    t.bigint "medical_record_id", null: false
    t.string "exam_type"
    t.date "exam_date"
    t.text "results"
    t.string "file_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["medical_record_id"], name: "index_exams_on_medical_record_id"
  end

  create_table "medical_records", force: :cascade do |t|
    t.bigint "pet_id", null: false
    t.bigint "veterinarian_id", null: false
    t.datetime "visit_date"
    t.text "diagnosis"
    t.text "treatment"
    t.text "prescription"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pet_id"], name: "index_medical_records_on_pet_id"
    t.index ["veterinarian_id"], name: "index_medical_records_on_veterinarian_id"
  end

  create_table "pets", force: :cascade do |t|
    t.string "name"
    t.string "species"
    t.string "breed"
    t.date "birth_date"
    t.decimal "weight"
    t.bigint "owner_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["owner_id"], name: "index_pets_on_owner_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name"
    t.string "phone"
    t.integer "role", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "rut"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["rut"], name: "index_users_on_rut", unique: true
  end

  add_foreign_key "appointments", "pets"
  add_foreign_key "appointments", "users", column: "veterinarian_id"
  add_foreign_key "available_slots", "users", column: "veterinarian_id"
  add_foreign_key "exams", "medical_records"
  add_foreign_key "medical_records", "pets"
  add_foreign_key "medical_records", "users", column: "veterinarian_id"
  add_foreign_key "pets", "users", column: "owner_id"
end
