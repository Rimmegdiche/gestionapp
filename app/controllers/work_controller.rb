class WorkController < ApplicationController
  include WorkHelper
  include WorkImage
  before_action :require_signin

  def index
    @images_count = Image.count
    @selected_theme = t(".def_select_theme")
    @selected_image_name = "радуга"
    @values_qty = Value.count
    @current_locale = I18n.locale
    session[:selected_theme_id] = nil
  end

  def choose_theme
    @themes = Theme.all.pluck(:name)
    respond_to :html, :js
  end

  def display_theme
    @image_data = {}
    I18n.locale = session[:current_locale] || I18n.default_locale
    current_user_id = current_user.id

    if params[:theme] == "-----"
      theme = "Select theme to leave your answer"
      theme_id = 1
      values_qty = Value.count.round
      data = {
        index: 0,
        name: "радуга",
        values_qty: values_qty,
        file: "raduga5обрез.jpg",
        image_id: 4,
        current_user_id: current_user_id,
        user_valued: false,
        common_ave_value: 0,
        value: 0
      }
    else
      theme = params[:theme]
      theme_id = Theme.find_by(name: theme)&.id

      unless theme_id
        flash[:alert] = "Thème introuvable."
        redirect_to choose_theme_path and return
      end

      data = show_image(theme_id, 0)

      if data.empty?
        flash[:alert] = "Aucune image disponible pour ce thème."
        redirect_to choose_theme_path and return
      end
    end

    session[:selected_theme_id] = theme_id
    image_data(theme, data)
  end
end
