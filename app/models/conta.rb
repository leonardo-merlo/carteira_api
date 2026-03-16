class Conta < ApplicationRecord
  self.table_name = "contas"
  
  belongs_to :usuario
  has_many :transacoes_enviadas,  class_name: "Transacao", foreign_key: "conta_origem_id"
  has_many :transacoes_recebidas, class_name: "Transacao", foreign_key: "conta_destino_id"
  
  validates :numero,  presence: true, uniqueness: true
  validates :saldo,   numericality: { greater_than_or_equal_to: 0 }
end