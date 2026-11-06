Rails.application.routes.draw do
  get "historial_transacciones/index"
  get "ratings/new"
  get "ratings/create"
  devise_for :credentials, controllers: {
  registrations: "credentials/registrations"
}

  root to: "home#index"
  get "home/index"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"


  resources :posts do
    resources :requests, only: [ :create, :new, :show ] do
      member do
        patch :accept
        patch :reject
        patch :confirm
      end
    end
    resources :images
    resources :reports, only: [ :new, :create ]
  end

  resources :requests, only: [ :index ] do
    member do
      patch :cancel
    end
    resources :ratings, only: [ :new, :create ]
  end

  resources :notifications, only: [ :index, :show ] do
    member do
      patch :mark_as_read
    end
  end

  resources :chats, only: [ :index, :show, :create ] do
    resources :messages, only: [ :create ]
  end

  resources :users, only: [ :index, :show ] do
    resources :reports, only: [ :new, :create ]
  end

  namespace :admin do
    resources :reports, only: [ :index, :show, :update ]
    root to: "dashboard#index"
    get "low_rated", to: "users#low_rated"
    get "suspended", to: "users#suspended"
    resources :users do
      member do
        patch :suspend
        patch :unsuspend
      end
    end
  end


  resources :messages, only: [] do
    resources :reports, only: [ :new, :create ]
  end

  get "/mi_perfil", to: "users#profile"

  get "historial", to: "historial_transacciones#index", as: :historial_transacciones

  resource :wishlist, only: [ :edit, :update ]
  resources :categories
end
