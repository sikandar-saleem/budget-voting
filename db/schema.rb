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

ActiveRecord::Schema[8.0].define(version: 2025_07_11_200400) do
  create_table "budget_limits", force: :cascade do |t|
    t.integer "category_id", null: false
    t.decimal "max_percentage", precision: 5, scale: 2, null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_budget_limits_on_category_id", unique: true
  end

  create_table "budgets", force: :cascade do |t|
    t.integer "organization_id", null: false
    t.decimal "total_amount", precision: 15, scale: 2, null: false
    t.integer "year", null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id", "year"], name: "index_budgets_on_organization_id_and_year", unique: true
    t.index ["organization_id"], name: "index_budgets_on_organization_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.integer "organization_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name", "organization_id"], name: "index_categories_on_name_and_organization_id", unique: true
    t.index ["organization_id"], name: "index_categories_on_organization_id"
  end

  create_table "impact_assessments", force: :cascade do |t|
    t.integer "category_id", null: false
    t.integer "sustainability_rating"
    t.integer "people_impacted"
    t.integer "implementation_duration"
    t.integer "cost_efficiency_rating"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_impact_assessments_on_category_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_organizations_on_name", unique: true
  end

  create_table "phase_rules", force: :cascade do |t|
    t.integer "voting_phase_id", null: false
    t.string "rule_type", null: false
    t.string "value", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["voting_phase_id", "rule_type"], name: "index_phase_rules_on_voting_phase_id_and_rule_type", unique: true
    t.index ["voting_phase_id"], name: "index_phase_rules_on_voting_phase_id"
  end

  create_table "phase_transitions", force: :cascade do |t|
    t.integer "voting_phase_id", null: false
    t.integer "next_phase_id", null: false
    t.string "condition_type", null: false
    t.string "condition_value", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["next_phase_id"], name: "index_phase_transitions_on_next_phase_id"
    t.index ["voting_phase_id", "next_phase_id"], name: "index_phase_transitions_on_voting_phase_id_and_next_phase_id", unique: true
    t.index ["voting_phase_id"], name: "index_phase_transitions_on_voting_phase_id"
  end

  create_table "phase_voters", force: :cascade do |t|
    t.integer "voting_phase_id", null: false
    t.integer "user_id", null: false
    t.string "role", default: "voter", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_phase_voters_on_user_id"
    t.index ["voting_phase_id", "user_id"], name: "index_phase_voters_on_voting_phase_id_and_user_id", unique: true
    t.index ["voting_phase_id"], name: "index_phase_voters_on_voting_phase_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.string "role", default: "user", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "votes", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "category_id", null: false
    t.decimal "amount", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "voting_phase_id"
    t.index ["category_id"], name: "index_votes_on_category_id"
    t.index ["user_id", "category_id", "voting_phase_id"], name: "index_votes_on_user_id_and_category_id_and_voting_phase_id", unique: true
    t.index ["user_id", "category_id"], name: "index_votes_on_user_id_and_category_id"
    t.index ["user_id"], name: "index_votes_on_user_id"
    t.index ["voting_phase_id"], name: "index_votes_on_voting_phase_id"
  end

  create_table "voting_phases", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.integer "organization_id", null: false
    t.datetime "start_date", null: false
    t.datetime "end_date", null: false
    t.string "status", default: "pending", null: false
    t.integer "phase_order", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id", "phase_order"], name: "index_voting_phases_on_organization_id_and_phase_order", unique: true
    t.index ["organization_id", "status"], name: "index_voting_phases_on_organization_id_and_status"
    t.index ["organization_id"], name: "index_voting_phases_on_organization_id"
  end

  add_foreign_key "budget_limits", "categories"
  add_foreign_key "budgets", "organizations"
  add_foreign_key "categories", "organizations"
  add_foreign_key "impact_assessments", "categories"
  add_foreign_key "phase_rules", "voting_phases"
  add_foreign_key "phase_transitions", "voting_phases"
  add_foreign_key "phase_transitions", "voting_phases", column: "next_phase_id"
  add_foreign_key "phase_voters", "users"
  add_foreign_key "phase_voters", "voting_phases"
  add_foreign_key "votes", "categories"
  add_foreign_key "votes", "users"
  add_foreign_key "votes", "voting_phases"
  add_foreign_key "voting_phases", "organizations"
end
