class Group < ApplicationRecord
  has_and_belongs_to_many :users

  belongs_to :creator, class_name: 'User', foreign_key: 'creator_id'
  has_many :group_posts, dependent: :destroy
end
