class ItemShopController < ApplicationController
  before_action :require_login

  def index
    # Lista gier użytkownika (dla których ma bibliotekę)
    @games = current_user.games
  end

  def show
    @game = Game.find(params[:id])
    @items = @game.items
  end

  def add_item
  @item = Item.find(params[:id])
  current_user.inventories.create(item: @item)
  redirect_to item_shop_path(@item.game), notice: "Przedmiot dodany do ekwipunku!"
end


  private

  def require_login
    redirect_to login_path, alert: "Musisz być zalogowany." unless current_user
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
