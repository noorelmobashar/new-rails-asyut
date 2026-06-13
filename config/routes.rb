Rails.application.routes.draw do
  # Posts Routes
  get "posts", to: "posts#index", as: :posts
  post "posts", to: "posts#create"
  get "posts/new", to: "posts#new", as: :new_post
  get "posts/:id/edit", to: "posts#edit", as: :edit_post
  get "posts/:id", to: "posts#show", as: :post
  patch "posts/:id", to: "posts#update"
  put "posts/:id", to: "posts#update"
  delete "posts/:id", to: "posts#destroy"

  # Users Routes
  get "users", to: "users#index", as: :users
  post "users", to: "users#create"
  get "users/new", to: "users#new", as: :new_user
  get "users/:id/edit", to: "users#edit", as: :edit_user
  get "users/:id", to: "users#show", as: :user
  patch "users/:id", to: "users#update"
  put "users/:id", to: "users#update"
  delete "users/:id", to: "users#destroy"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
