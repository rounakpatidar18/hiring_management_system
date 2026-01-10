Rails.application.routes.draw do
  devise_for :users
  resource :profile, only: :show
  resources :jobs do
    resources :job_applications, only: :create
  end

  namespace :admin do
    get "dashboard", to: "dashboard#index"
  end
  namespace :recruiter do
    resources :jobs, only: [ :index, :show ]
  end

  namespace :api do
    namespace :v1 do
      resources :jobs
    end
  end
  resources :job_applications, only: [] do
    member do
      patch :shortlist
      patch :reject
    end
  end

  root "jobs#index"
end
# user = User.create(
#   email: "admin@example.com",
#   password: "password123",
#   password_confirmation: "password123",
#   role: :admin
# )

# user = User.create(email: "recruiter@gmail.com",
# password: "recruiter",
# password_confirmation: "recruiter", role: :recruiter)
# recruiter

# user = User.create(email: "r@gmail.",
# password: "rounak",
# password_confirmation: "rounak", role: :candidate)
