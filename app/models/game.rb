class Game < ApplicationRecord
  # tu sa te wszystkie polaczenia co gra ma
  belongs_to :publisher
  has_many :libraries
  has_many :users, through: :libraries

  has_many :inventories
  has_many :reviews

  has_many :game_genres
  has_many :genres, through: :game_genres

  has_many :items

  # pilnuj zeby cena nie byla ujemna bo biznes padnie
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  # obrazek gry
  has_one_attached :image
end
