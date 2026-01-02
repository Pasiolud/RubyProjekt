class CreateGroupPosts < ActiveRecord::Migration[8.1]
  def change
    create_table :group_posts do |t|
      t.text :content
      t.references :group, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
