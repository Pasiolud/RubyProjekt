class Game < ApplicationRecord
  belongs_to :publisher
  has_many :libraries
  has_many :users, through: :libraries

  has_many :inventories
  has_many :reviews

  has_many :game_genres
  has_many :genres, through: :game_genres

  has_many :items
end
