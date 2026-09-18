Rails.application.routes.draw do
  devise_for :credentials
  
  root to: 'home#index'
  get "home/index"

  resources :posts, except: [:edit]
  devise_scope :credential do
end
