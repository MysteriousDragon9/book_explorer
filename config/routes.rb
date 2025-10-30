Rails.application.routes.draw do
  get "pages/about"
  get "authors/index"
  get "authors/show"
  get "books/index"
  get "books/show"
 # Root path book index
 root "books#index"

 # Author , Book , review

 resources :authors, only: [ :index, :show ]
 resources :books, only: [ :index, :show ] do
  resources :reviews, only: [ :create, :destroy ]
 end

 get "/about", to: "page#about"
end
