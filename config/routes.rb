Rails.application.routes.draw do
  resources :blogs do
    collection do
      get :published
      get :unpublished
    end
    resources :comments, only: [:create, :destroy]
    member do
      patch :publish
    end
  end

  root "blogs#index"
end