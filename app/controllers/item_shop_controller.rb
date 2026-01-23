class ItemShopController < ApplicationController
  before_action :require_login

  def index
    # wszystkie gry co maja jakies itemki
    @games = current_user.games.joins(:items).distinct
  end

  def show
    @game = Game.find(params[:id])
    @items = @game.items
    @inventory_counts = current_user.inventories.where(item: @items).group(:item_id).count
  end

  def add_item
    @item = Item.find(params[:id])
    price = @item.price || 0

    # masz kase to kupuj
    if current_user.balance >= price
      ActiveRecord::Base.transaction do
        # odejmij hajs i dodaj do plecaka
        current_user.update!(balance: current_user.balance - price)
        current_user.inventories.create!(item: @item)
      end
      redirect_to item_shop_path(@item.game), notice: "Kupiono przedmiot za #{price} PLN!"
    else
      redirect_to item_shop_path(@item.game), alert: "Niewystarczające środki (Koszt: #{price} PLN)."# jak nie ma pieniazkow to elo
    end
  end


  private

  def require_login
    redirect_to login_path, alert: "Musisz być zalogowany." unless current_user
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
