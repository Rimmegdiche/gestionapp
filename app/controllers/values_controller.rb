class ValuesController < ApplicationController
  before_action :require_signin

  def create
    image_id = params[:image_id]
    theme_id = params[:theme_id]
    value = params[:value].to_i

    user_value = Value.find_or_initialize_by(user_id: current_user.id, image_id: image_id)
    user_value.value = value

    if user_value.save
      flash[:notice] = "Votre évaluation a été enregistrée."
    else
      flash[:alert] = "Erreur lors de l'enregistrement."
    end

    redirect_to display_theme_path(theme: Theme.find(theme_id).name)
  end
end
