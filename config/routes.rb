Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :check_sheets, only: %w[index show new create] do
    resources :check_sheet_items, only: %w[new create]
    resources :pareto_distributions, only: %w[index]
  end
  resources :check_sheet_items, only: %w[new create]
  resources :check_sheet_logs, only: %w[create]

end
