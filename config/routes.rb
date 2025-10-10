Rails.application.routes.draw do
  get "todos/new"
  root 'todos#index'
  resources :todos
end
