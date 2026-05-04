Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  namespace :admin do
    root "dashboard#index"
    get "dashboard/stats", to: "dashboard#stats", as: :dashboard_stats
    resources :case_studies
    resources :posts
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "pages#home"

  get "about", to: "pages#about"
  get "resume", to: "pages#resume"
  get "contact", to: "pages#contact"

  get "/cases", to: "case_studies#index", as: :cases
end
