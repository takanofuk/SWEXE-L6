Rails.application.routes.draw do
  resources :products
  resources :carts, only: [:show]
  resources :cart_items, only: [:new, :create, :destroy]  # ←これが重要！

  root "products#index"
end
