class Item < ApplicationRecord
  belongs_to :game
  has_many :inventories
  has_many :users, through: :inventories

  validates :name, presence: true
end
