class InventoriesController < ApplicationController
  before_action :require_login

  def index
    # Pobieramy gry, które użytkownik ma w bibliotece
    @games = current_user.games.includes(:items)
  end

  def add_item
  item = Item.find(params[:item_id])
  # Tworzymy nowy wpis, nawet jeśli użytkownik już ma taki przedmiot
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
