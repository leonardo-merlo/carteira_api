Rails.application.routes.draw do
  resources :usuarios do
    resources :contas, only: [:index, :create, :show]
  end

  resources :contas, only: [] do
    resources :transacoes, only: [:index, :create]
    member do
      post :transferir
    end
  end
end