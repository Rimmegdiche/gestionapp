class Value < ApplicationRecord
  belongs_to :user
  belongs_to :image

  def self.user_valued_exists(user_id, image_id)
    val = find_by(user_id: user_id, image_id: image_id)
    if val
      [ 1, val.value ]
    else
      [ 0, 0 ]
    end
  end
end
