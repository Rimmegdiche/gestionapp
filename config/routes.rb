Rails.application.routes.draw do
  # Pages principales
  get "main/home"
  get "main/help"
  get "main/about"
  get "main/contact"

  # Sessions
  get    "signin",  to: "sessions#new"
  post   "signin",  to: "sessions#create"
  delete "signout", to: "sessions#destroy"

  # Utilisateurs
  resources :users, only: [ :new, :create ]
  resources :values, only: [ :create ]

  # Thèmes et clients
  resources :themes
  resources :clients

  # Images & valeurs
  resources :images do
    get :charts, on: :collection
    resources :values, only: [ :create ]
  end

  # Routes pour le travail avec thèmes/images
  get  "work",           to: "work#index"
  get  "choose_theme",   to: "work#choose_theme"
  match "display_theme", to: "work#display_theme", via: [ :get, :post ]


  # API AJAX navigation
  namespace :api do
    get "next_image", to: "api#next_image"
    get "prev_image", to: "api#prev_image"
  end

  # Page d'accueil
  root "work#index"

  # Health check pour Rails
  get "up" => "rails/health#show", as: :rails_health_check
end
