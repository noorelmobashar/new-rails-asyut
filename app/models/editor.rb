class Editor < ApplicationRecord
  # Many-to-Many: An editor has many posts through post_editors join table
  has_many :post_editors
  has_many :posts, through: :post_editors
end
