class Transacao < ApplicationRecord
  self.table_name = "transacaos"
  belongs_to :conta_origem, class_name: "Conta"
  belongs_to :conta_destino, class_name: "Conta"
  
  validates :valor, presence: true, numericality: { greater_than: 0 }
  validates :tipo,  presence: true
end
