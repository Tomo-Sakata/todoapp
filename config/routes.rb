Rails.application.routes.draw do
  get "todos/new"
  root 'pages#home'
  get '/about', to: 'pages#about'
  resources :todos
end
