class Usuario < ApplicationRecord
    self.table_name = "usuarios"
    has_many :contas
    
    validates :nome,  presence: true
    validates :email, presence: true, uniqueness: true
end
