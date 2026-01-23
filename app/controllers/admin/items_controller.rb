class Admin::ItemsController < ApplicationController
  before_action :require_admin

  def new
    @item = Item.new
    # pobiea gry bo bez tego nie wybierzesz przedmiotu
    @games = Game.all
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
    # usun przedmiot z bazy
    @item = Item.find(params[:id])
    @item.destroy
    redirect_to admin_dashboard_path, notice: "Przedmiot '#{@item.name}' został usunięty pomyślnie!"
  end

  private

  def item_params
    params.require(:item).permit(:name, :game_id, :price, :image)
  end
end
