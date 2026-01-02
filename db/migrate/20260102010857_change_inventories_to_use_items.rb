class ChangeInventoriesToUseItems < ActiveRecord::Migration[8.1]
  def change
    remove_reference :inventories, :game, foreign_key: true
    add_reference :inventories, :item, null: false, foreign_key: true
  end
end
