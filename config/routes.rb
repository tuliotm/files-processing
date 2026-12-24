Rails.application.routes.draw do
  devise_for :users
  resources :documents, only: [:new, :create, :index]
  resources :reports, only: [:index, :show]
  root to: 'documents#index'
end
