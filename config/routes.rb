Rails.application.routes.draw do
  resource :session
  if Rails.configuration.action_mailer.perform_deliveries != false
    resources :passwords, param: :token, only: %i[new create edit update]
  end

  namespace :admin do
    root "dashboard#index"
    get "dashboard/stats", to: "dashboard#stats", as: :dashboard_stats
    resources :case_studies
    resources :posts
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  scope "(:locale)", locale: /pt-br/ do
    get "/", to: "pages#home", as: :root
    get "about", to: "pages#about"
    get "resume", to: "pages#resume"
    get "projects", to: "pages#projects"
    get "contact", to: "pages#contact"
  end

  resources :cases, controller: "case_studies", param: :slug, only: %i[index show]
  resources :posts, param: :slug, only: %i[index show]
  get "robots.txt", to: "sitemaps#robots", defaults: { format: :text }, as: :robots
  get "llms.txt", to: "sitemaps#llms", defaults: { format: :text }, as: :llms
  get "sitemap.xml", to: "sitemaps#show", defaults: { format: :xml }, as: :sitemap
end
