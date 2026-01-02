class User < ApplicationRecord
  
  has_many :libraries
  has_many :games, through: :libraries

  has_many :inventories
  has_many :reviews

  has_and_belongs_to_many :groups
  has_many :group_posts
  has_many :created_groups, class_name: 'Group', foreign_key: 'creator_id'

  validates :balance, numericality: { greater_than_or_equal_to: 0 }

end
