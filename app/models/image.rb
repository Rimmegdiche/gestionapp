class Image < ApplicationRecord
  belongs_to :theme

  # 📌 Scope pour récupérer les images d’un thème
  scope :theme_images, ->(theme_id) {
    select(:id, :name, :file, :ave_value).where(theme_id: theme_id)
  }

  # Optionnel : méthode pour retrouver une image
  def self.find_image(id)
    find_by(id: id)
  end
end

