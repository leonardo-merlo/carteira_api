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

ActiveRecord::Schema[8.1].define(version: 2026_03_16_123638) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "contas", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "numero", null: false
    t.decimal "saldo", precision: 15, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.bigint "usuario_id", null: false
    t.index ["usuario_id"], name: "index_contas_on_usuario_id"
  end

  create_table "transacaos", force: :cascade do |t|
    t.bigint "conta_destino_id", null: false
    t.bigint "conta_origem_id", null: false
    t.datetime "created_at", null: false
    t.string "status", default: "pendente"
    t.string "tipo"
    t.datetime "updated_at", null: false
    t.decimal "valor", precision: 15, scale: 2, null: false
    t.index ["conta_destino_id"], name: "index_transacaos_on_conta_destino_id"
    t.index ["conta_origem_id"], name: "index_transacaos_on_conta_origem_id"
  end

  create_table "usuarios", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "nome"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "contas", "usuarios"
  add_foreign_key "transacaos", "contas", column: "conta_destino_id"
  add_foreign_key "transacaos", "contas", column: "conta_origem_id"
end
