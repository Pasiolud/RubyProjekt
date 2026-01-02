class AddEconomyToUsersGamesItems < ActiveRecord::Migration[8.1]
  def change
    # Portfel użytkownika (domyślnie 0.00)
    add_column :users, :balance, :decimal, precision: 10, scale: 2, default: 0.0
    # Ceny gier i przedmiotów
    add_column :games, :price, :decimal, precision: 10, scale: 2, default: 0.0
    add_column :items, :price, :decimal, precision: 10, scale: 2, default: 0.0
  end
end
