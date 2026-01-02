class Item < ApplicationRecord
  belongs_to :game
  has_many :inventories
  has_many :users, through: :inventories

  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  has_one_attached :image

end
