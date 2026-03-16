class TransacoesController < ApplicationController
  def index
    @conta = Conta.find(params[:conta_id])
    @transacoes = @conta.transacoes_enviadas.order(created_at: :desc)
    render json: @transacoes
  end
end