class User < ApplicationRecord
  validates :name, presence: true
  validates :DOB, presence: true
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
  validates :phone_number, presence: true
  validates :address, presence: true
end
