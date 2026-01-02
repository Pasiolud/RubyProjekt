class ValidatePriceNotNull < ActiveRecord::Migration[8.1]
  def change
    # Zmieniamy kolumny, aby nie akceptowały wartości NULL
    change_column_null :games, :price, false
    change_column_null :items, :price, false
    change_column_null :users, :balance, false
  end
end
