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

ActiveRecord::Schema[8.1].define(version: 2026_11_05_022137) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "badges_sashes", force: :cascade do |t|
    t.integer "badge_id"
    t.datetime "created_at"
    t.boolean "notified_user", default: false
    t.integer "sash_id"
    t.index ["badge_id", "sash_id"], name: "index_badges_sashes_on_badge_id_and_sash_id"
    t.index ["badge_id"], name: "index_badges_sashes_on_badge_id"
    t.index ["sash_id"], name: "index_badges_sashes_on_sash_id"
  end

  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "name"
    t.datetime "updated_at", null: false
  end

  create_table "chats", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "request_id"
    t.datetime "updated_at", null: false
    t.bigint "user_one_id", null: false
    t.bigint "user_two_id", null: false
    t.index ["request_id"], name: "index_chats_on_request_id"
    t.index ["user_one_id"], name: "index_chats_on_user_one_id"
    t.index ["user_two_id"], name: "index_chats_on_user_two_id"
  end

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

  create_table "images", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "post_id", null: false
    t.datetime "updated_at", null: false
    t.index ["post_id"], name: "index_images_on_post_id"
  end

  create_table "merit_actions", force: :cascade do |t|
    t.string "action_method"
    t.integer "action_value"
    t.datetime "created_at", null: false
    t.boolean "had_errors", default: false
    t.boolean "processed", default: false
    t.text "target_data"
    t.integer "target_id"
    t.string "target_model"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["processed"], name: "index_merit_actions_on_processed"
  end

  create_table "merit_activity_logs", force: :cascade do |t|
    t.integer "action_id"
    t.datetime "created_at"
    t.string "description"
    t.integer "related_change_id"
    t.string "related_change_type"
  end

  create_table "merit_score_points", force: :cascade do |t|
    t.datetime "created_at"
    t.string "log"
    t.bigint "num_points", default: 0
    t.bigint "score_id"
    t.index ["score_id"], name: "index_merit_score_points_on_score_id"
  end

  create_table "merit_scores", force: :cascade do |t|
    t.string "category", default: "default"
    t.bigint "sash_id"
    t.index ["sash_id"], name: "index_merit_scores_on_sash_id"
  end

  create_table "messages", force: :cascade do |t|
    t.bigint "chat_id", null: false
    t.datetime "created_at", null: false
    t.text "mensaje"
    t.datetime "read_at"
    t.bigint "reciever_id", null: false
    t.bigint "sender_id", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id"], name: "index_messages_on_chat_id"
    t.index ["reciever_id", "read_at"], name: "index_messages_on_reciever_id_and_read_at"
    t.index ["reciever_id"], name: "index_messages_on_reciever_id"
    t.index ["sender_id"], name: "index_messages_on_sender_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "kind", default: "solicitud", null: false
    t.boolean "read"
    t.bigint "report_id"
    t.bigint "request_id"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["report_id"], name: "index_notifications_on_report_id"
    t.index ["request_id", "user_id", "kind"], name: "index_notifications_on_request_id_and_user_id_and_kind", unique: true
    t.index ["request_id"], name: "index_notifications_on_request_id"
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.bigint "category_id"
    t.datetime "created_at", null: false
    t.string "descripcion"
    t.string "estado"
    t.date "fecha"
    t.string "modalidad"
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["category_id"], name: "index_posts_on_category_id"
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "ratings", force: :cascade do |t|
    t.text "comment"
    t.datetime "created_at", null: false
    t.bigint "rated_id", null: false
    t.bigint "rater_id", null: false
    t.bigint "request_id", null: false
    t.integer "score"
    t.datetime "updated_at", null: false
    t.index ["rated_id"], name: "index_ratings_on_rated_id"
    t.index ["rater_id"], name: "index_ratings_on_rater_id"
    t.index ["request_id", "rater_id"], name: "index_ratings_on_request_id_and_rater_id", unique: true
    t.index ["request_id"], name: "index_ratings_on_request_id"
  end

  create_table "reports", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.integer "reason", null: false
    t.bigint "reportable_id"
    t.string "reportable_type"
    t.text "reported_content"
    t.bigint "reported_user_id", null: false
    t.bigint "reporter_id", null: false
    t.datetime "reviewed_at"
    t.bigint "reviewed_by_id"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["reportable_type", "reportable_id"], name: "index_reports_on_reportable"
    t.index ["reported_user_id"], name: "index_reports_on_reported_user_id"
    t.index ["reporter_id", "reportable_type", "reportable_id"], name: "index_reports_on_reporter_and_reportable", unique: true
    t.index ["reporter_id"], name: "index_reports_on_reporter_id"
    t.index ["reviewed_by_id"], name: "index_reports_on_reviewed_by_id"
    t.index ["status"], name: "index_reports_on_status"
  end

  create_table "requests", force: :cascade do |t|
    t.boolean "confirmed_by_solicitado"
    t.boolean "confirmed_by_solicitante"
    t.datetime "created_at", null: false
    t.string "estado"
    t.datetime "finalized_at"
    t.integer "id_publicacion"
    t.integer "id_requester"
    t.integer "id_solicitado"
    t.integer "id_solicitante"
    t.text "mensaje"
    t.bigint "post_id", null: false
    t.datetime "updated_at", null: false
    t.index ["finalized_at"], name: "index_requests_on_finalized_at"
    t.index ["id_requester"], name: "index_requests_on_id_requester"
    t.index ["id_solicitado"], name: "index_requests_on_id_solicitado"
    t.index ["id_solicitante"], name: "index_requests_on_id_solicitante"
    t.index ["post_id"], name: "index_requests_on_post_id"
  end

  create_table "sashes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.float "average_rating", default: 0.0
    t.datetime "created_at", null: false
    t.integer "level", default: 0
    t.string "name"
    t.integer "sash_id"
    t.string "status", default: "activo"
    t.datetime "updated_at", null: false
  end

  create_table "wishlist_items", force: :cascade do |t|
    t.bigint "category_id"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.text "note"
    t.datetime "updated_at", null: false
    t.bigint "wishlist_id", null: false
    t.index ["category_id"], name: "index_wishlist_items_on_category_id"
    t.index ["wishlist_id"], name: "index_wishlist_items_on_wishlist_id"
  end

  create_table "wishlists", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_wishlists_on_user_id", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "chats", "requests"
  add_foreign_key "chats", "users", column: "user_one_id"
  add_foreign_key "chats", "users", column: "user_two_id"
  add_foreign_key "credentials", "users"
  add_foreign_key "images", "posts"
  add_foreign_key "messages", "chats"
  add_foreign_key "messages", "users", column: "reciever_id"
  add_foreign_key "messages", "users", column: "sender_id"
  add_foreign_key "notifications", "reports"
  add_foreign_key "notifications", "requests"
  add_foreign_key "notifications", "users"
  add_foreign_key "posts", "categories"
  add_foreign_key "posts", "users"
  add_foreign_key "ratings", "requests"
  add_foreign_key "ratings", "users", column: "rated_id"
  add_foreign_key "ratings", "users", column: "rater_id"
  add_foreign_key "reports", "users", column: "reported_user_id"
  add_foreign_key "reports", "users", column: "reporter_id"
  add_foreign_key "reports", "users", column: "reviewed_by_id"
  add_foreign_key "requests", "posts"
  add_foreign_key "wishlist_items", "categories"
  add_foreign_key "wishlist_items", "wishlists"
  add_foreign_key "wishlists", "users"
end
