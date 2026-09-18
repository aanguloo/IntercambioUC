Rails.application.routes.draw do
  devise_for :credentials
  
  
  root 'home#index'
  get "home/index"

  resources :posts, except: [:edit]

end
