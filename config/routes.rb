Rails.application.routes.draw do
  resources :characters do
    collection do
      post :generate
    end
  end

  root "characters#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
