# app/models/theme.rb
class Theme < ApplicationRecord
  has_many :images

  def self.find_theme_id(theme_name)
    theme = Theme.find_by(name: theme_name)
    theme&.id || 1
  end
end
