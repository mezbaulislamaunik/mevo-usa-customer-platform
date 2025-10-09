class Vehicle < ApplicationRecord
  belongs_to :user

  validates :vin, presence: true, uniqueness: true
  validates :user_id, presence: true
end
