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

ActiveRecord::Schema[8.1].define(version: 2026_09_18_001815) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "credentials", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "role", default: "estudiante", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["email"], name: "index_credentials_on_email", unique: true
    t.index ["reset_password_token"], name: "index_credentials_on_reset_password_token", unique: true
    t.index ["user_id"], name: "index_credentials_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.string "categoria"
    t.datetime "created_at", null: false
    t.string "descripcion"
    t.string "estado"
    t.date "fecha"
    t.string "modalidad"
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.float "average_rating"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "registration_date"
    t.string "status"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "credentials", "users"
  add_foreign_key "posts", "users"
end
