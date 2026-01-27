Rails.application.routes.draw do
  resources :blogs do
    resources :comments, only: [:create, :destroy]
    member do
      patch :publish
    end
  end

  root "blogs#index"
end