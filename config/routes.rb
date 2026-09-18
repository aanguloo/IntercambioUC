Rails.application.routes.draw do
  devise_for :credentials, controllers: {
  registrations: 'credentials/registrations'
}
  
  root to: 'home#index'
  get "home/index"

  resources :posts, except: [:edit]
end
