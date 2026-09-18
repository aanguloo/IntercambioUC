Rails.application.routes.draw do
  
  
  root 'home#index'
  get "home/index"

  resources :posts, except: [:edit]

end
