Rails.application.routes.draw do
  # Healthcheck
  get "up" => "rails/health#show", as: :rails_health_check

  # Users
  resources :users, only: [:index, :show, :create]

  # Games
  resources :games do
    collection do
      get :search
    end

    resources :reviews, only: [:create]
  end

  resources :groups do
    resources :group_posts, only: [:create, :destroy]
    delete :remove_user, on: :member
    post :join, on: :member
    delete :leave, on: :member
  end

  # Publishers
  resources :publishers, only: [:index, :show]

  # Libraries
  resources :libraries, only: [:create, :index, :destroy]
  get 'my_library', to: 'libraries#index'


  # inven
  resources :inventories, only: [:index, :create, :destroy]

  get 'my_inventory', to: 'inventories#index'
  post 'inventories/add_item', to: 'inventories#add_item', as: :add_inventory_item

  # item_shop
  # config/routes.rb
  resources :item_shop, only: [:index, :show] do
    post 'add_item', on: :member
  end

  namespace :admin do
    get '/', to: 'dashboard#index', as: :dashboard # Nowa trasa dla panelu admina
    resources :games, only: [:new, :create, :edit, :update, :destroy] # Dodano :destroy
    resources :items, only: [:new, :create, :edit, :update, :destroy] # Dodano :destroy
    resources :publishers, only: [:new, :create, :edit, :update, :destroy] # Dodano :destroy

    resources :games_dashboard, only: [:index]
    resources :items_dashboard, only: [:index]
    resources :publishers_dashboard, only: [:index]
  end

  # Dla portfela
  resource :wallet, only: [:show], controller: 'wallet' do
    post :top_up
  end

  # Auth
  post 'signup', to: 'users#create'
  get 'signup', to: 'users#new'

  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  root "games#index"

end
