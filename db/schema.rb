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

ActiveRecord::Schema[8.1].define(version: 2026_06_05_174604) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "check_sheet_items", force: :cascade do |t|
    t.bigint "check_sheet_id", null: false
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["check_sheet_id"], name: "index_check_sheet_items_on_check_sheet_id"
  end

  create_table "check_sheet_logs", force: :cascade do |t|
    t.bigint "check_sheet_item_id", null: false
    t.datetime "created_at", null: false
    t.datetime "timestamp"
    t.datetime "updated_at", null: false
    t.decimal "value"
    t.index ["check_sheet_item_id"], name: "index_check_sheet_logs_on_check_sheet_item_id"
  end

  create_table "check_sheets", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.uuid "project_id"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "check_sheet_items", "check_sheets"
  add_foreign_key "check_sheet_logs", "check_sheet_items"
end
