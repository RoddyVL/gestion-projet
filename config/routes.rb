Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root to: "goals#index"

  get "goals", to: "goals#index", as: :goals
  get "/goals/new", to: "goals#new", as: :new_goals
  post "/goals", to: "goals#create"

  get "goals/:goal_id/categories", to: "categories#index", as: :categories
  post "goals/:goal_id/categories", to: "categories#create"

  get "/categories/:category_id/steps/new", to: "steps#new", as: :new_category_steps
  post "/categories/:category_id/steps", to: "steps#create", as: :category_steps

  get "/goals/:goal_id/availabilities", to: "availabilities#index", as: :goal_availabilities
  post "/goals/:goal_id/availabilities", to: "availabilities#create", as:  :goal_availability

  post "/goals/:goal_id/work_sessions", to: "work_sessions#create", as: :goal_work_sessions
end
