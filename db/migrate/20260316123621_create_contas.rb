class CreateContas < ActiveRecord::Migration[8.1]
  def change
    create_table :contas do |t|
      t.string :numero, null: false
      t.decimal :saldo, precision: 15, scale: 2, null: false, default: 0
      t.references :usuario, null: false, foreign_key: true

      t.timestamps
    end
  end
end
