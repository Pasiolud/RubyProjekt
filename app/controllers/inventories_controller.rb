class InventoriesController < ApplicationController
  before_action :require_login

  def index
    # wez te gry co user ma w bibliotece i ich itemy
    user_inventories = current_user.inventories.includes(item: :game)
    # pogrupuj to po grach zeby byl porzadek
    @games_with_owned_items = {}
    user_inventories.each do |inventory|
      game = inventory.item.game
      @games_with_owned_items[game] ||= []
      @games_with_owned_items[game] << inventory.item
    end
    # ile sztuk danego itema mamy
    @item_quantities = user_inventories.group(:item_id).count
  end

  def add_item
  item = Item.find(params[:item_id])
  # stworz wpis nawet jak juz cos takiego ma
  current_user.inventories.create!(item: item)
  redirect_to my_inventory_path, notice: "#{item.name} dodano do ekwipunku!"
  end


  private

  def require_login
    redirect_to login_path, alert: "Musisz być zalogowany." unless current_user
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
