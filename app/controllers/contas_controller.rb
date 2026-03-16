class ContasController < ApplicationController
  def index
    @usuario = Usuario.find(params[:usuario_id])
    @contas = @usuario.contas
    render json: @contas
  end

  def show
    @conta = Conta.find(params[:id])
    render json: @conta
  end

  def create
    @usuario = Usuario.find(params[:usuario_id])
    @conta = @usuario.contas.new(conta_params)
    if @conta.save
      render json: @conta, status: :created
    else
      render json: { errors: @conta.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def transferir
    @conta_origem = Conta.find(params[:id])
    @conta_destino = Conta.find(params[:conta_destino_id])
    valor = params[:valor].to_f

    ActiveRecord::Base.transaction do
      @conta_origem.decrement!(:saldo, valor)
      @conta_destino.increment!(:saldo, valor)
      Transacao.create!(
        conta_origem: @conta_origem,
        conta_destino: @conta_destino,
        valor: valor,
        tipo: "transferencia",
        status: "concluida"
      )
    end

    render json: { mensagem: "Transferência realizada com sucesso" }
  rescue => e
    render json: { erro: e.message }, status: :unprocessable_entity
  end

  private

  def conta_params
    params.require(:conta).permit(:numero, :saldo)
  end
end