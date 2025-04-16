Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }

  resources :users, only: [:show] # 👈 Add this line
  resources :replies, only: [:show, :create] do
    resources :likes, only: [:create, :destroy]
    resources :replies, only: [:create]
  end
  
  
  

  resources :friends
  resources :posts do
    resources :replies, only: [:create, :destroy]
    resources :likes, only: [:create, :destroy]
  end

  root 'posts#index'
  get 'search', to: 'search#index'

end
