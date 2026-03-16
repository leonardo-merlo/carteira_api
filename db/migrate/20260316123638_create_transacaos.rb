class CreateTransacaos < ActiveRecord::Migration[8.1]
  def change
    create_table :transacaos do |t|
      t.decimal :valor, precision: 15, scale: 2, null: false
      t.string :tipo
      t.string :status, default: "pendente"
      t.references :conta_origem, null: false, foreign_key: { to_table: :contas }
      t.references :conta_destino, null: false, foreign_key: { to_table: :contas }

      t.timestamps
    end
  end
end
