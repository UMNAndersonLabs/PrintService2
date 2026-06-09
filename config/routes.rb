Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  #
  get "/order/new", to: "order#new"
  get "/material/delete/:id", to: "material#delete"
  post "/material/create", to: "material#create"
  delete "/sliced_file/:id", to: "sliced_file#delete"
  get "material/new", to: "material#new"
  get "/material", to: "material#all"
  get "/material/:id", to: "material#show"
  get "/order/:id", to: "order#show", as: "order"
  patch "/material.:id", to: "material#update"
  patch "/attachments/upload", to: "attachment#update"
  patch "/order/submit/:id", to: "order#submit"
  get "/order/:id/estimate", to: "order#estimate"
  get "/auth_session/new", to: "auth_session#new"
  get "/auth_session/create", to: "auth_session#create"
  # get "/user/all", to: "user#all"
  # resource :user
  resources :user
  resources :tab
  # get "/google_sign_in/callback", to: "auth_session#create"
end
