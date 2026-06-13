class User < ApplicationRecord
  has_secure_password
  has_many :posts

  validates :name, :DOB, :email, :phone_number, presence: true
  validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
end
