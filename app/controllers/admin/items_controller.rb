class Admin::ItemsController < ApplicationController
  before_action :require_admin

  def new
    @item = Item.new
    @games = Game.all # Potrzebne do wyboru gry, do której należy przedmiot
  end

  def create
    @item = Item.new(item_params)
    if @item.save
      redirect_to item_shop_path(@item.game), notice: "Przedmiot został dodany pomyślnie!"
    else
      @games = Game.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @item = Item.find(params[:id])
    @games = Game.all
  end

  def update
    @item = Item.find(params[:id])
    if @item.update(item_params)
      redirect_to item_shop_path(@item.game), notice: "Przedmiot został zaktualizowany pomyślnie!"
    else
      @games = Game.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @item = Item.find(params[:id])
    @item.destroy
    redirect_to admin_dashboard_path, notice: "Przedmiot '#{@item.name}' został usunięty pomyślnie!"
  rescue ActiveRecord::DeleteRestrictionError => e
    redirect_to admin_dashboard_path, alert: "Nie można usunąć przedmiotu '#{@item.name}': #{e.message}"
  end

  private

  def item_params
    params.require(:item).permit(:name, :game_id, :price, :image)
  end
end
