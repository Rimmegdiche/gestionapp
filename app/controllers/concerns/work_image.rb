module WorkImage
  extend ActiveSupport::Concern
  include WorkHelper

  def show_image(theme_id, image_index)
    theme_images = Image.where(theme_id: theme_id).order(:id)
    return {} if theme_images.empty? || theme_images[image_index].nil?

    one_image = theme_images[image_index]
    current_user_id = current_user.id
    image_id = one_image.id

    user_valued, value = Value.user_valued_exists(current_user_id, image_id)
    values_qty = Value.count

    common_ave_value = 0
    if user_valued == 1
      common_ave_value = one_image.ave_value || 0
      common_ave_value = common_ave_value.round
    end

    {
      index: image_index,
      values_qty: values_qty,
      current_user_id: current_user_id,
      theme_id: theme_id,
      images_arr_size: theme_images.size,
      image_id: image_id,
      name: one_image.name,
      file: one_image.file,
      user_valued: user_valued,
      value: value,
      common_ave_value: common_ave_value
    }
  end
end
