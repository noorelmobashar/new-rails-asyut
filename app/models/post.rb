class Post < ApplicationRecord
  # One-to-Many: A post belongs to a user
  belongs_to :user

  # Creator association: alias for the user who created the post
  belongs_to :creator, class_name: "User", foreign_key: "user_id"

  # Many-to-Many: A post has many editors through post_editors join table
  has_many :post_editors
  has_many :editors, through: :post_editors
end
