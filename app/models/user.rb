class User < ApplicationRecord
  belongs_to :client_info, foreign_key: :client_id
  belongs_to :role
  has_many :vehicles, dependent: :destroy

  validates :name, :email, :username, presence: true
  validates :email, :username, uniqueness: true
end
