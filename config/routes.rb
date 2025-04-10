Rails.application.routes.draw do
  resources :videos, only: [:new, :create, :show]

  root "videos#new"

  get "up" => "rails/health#show", as: :rails_health_check
end
