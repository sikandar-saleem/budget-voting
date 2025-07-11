Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Authentication routes
  get 'signup', to: 'users#new', as: 'signup'
  get 'login', to: 'sessions#new', as: 'login'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy', as: 'logout'
  
  # Dashboard
  get 'dashboard', to: 'dashboard#index', as: 'dashboard'
  
  # Resources
  resources :users, except: [:index, :destroy]
  resources :organizations do
    member do
      post :create_default_phases
    end
    
    resources :categories, shallow: true
    resources :budgets, shallow: true
    resources :voting_phases, shallow: true do
      member do
        post :activate
        post :complete
      end
      
      resources :phase_rules, shallow: true, except: [:index, :show]
      resources :phase_voters, shallow: true, except: [:index, :show]
      resources :phase_transitions, shallow: true, except: [:index, :show]
    end
  end
  
  resources :categories, only: [] do
    resources :budget_limits, except: [:index, :show, :destroy], shallow: true
    resources :votes, except: [:index, :show], shallow: true
    resources :impact_assessments, except: [:index, :show, :destroy], shallow: true
  end
  
  # Voting phases
  get 'voting_phases/:id/report', to: 'voting_phases#report', as: 'voting_phase_report'
  
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "organizations#index"
end
