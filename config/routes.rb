Rails.application.routes.draw do
  root "produtos#index"

  resources :produtos
  resources :vendas, only: [:new, :create]
end