class Admin::GamesController < ApplicationController
  before_action :require_admin

  def new
    @game = Game.new
    @publishers = Publisher.all # Potrzebne do wyboru wydawcy w formularzu
  end

  def create
    @game = Game.new(game_params)
    if @game.save
      redirect_to game_path(@game), notice: "Gra została dodana pomyślnie!"
    else
      @publishers = Publisher.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @game = Game.find(params[:id])
    @publishers = Publisher.all
  end

  def update
    @game = Game.find(params[:id])
    if @game.update(game_params)
      redirect_to game_path(@game), notice: "Gra została zaktualizowana pomyślnie!"
    else
      @publishers = Publisher.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @game = Game.find(params[:id])
    @game.destroy
    redirect_to admin_dashboard_path, notice: "Gra '#{@game.title}' została usunięta pomyślnie!"
  rescue ActiveRecord::DeleteRestrictionError => e
    redirect_to admin_dashboard_path, alert: "Nie można usunąć gry '#{@game.title}': #{e.message}"
  end

  private

  def game_params
    params.require(:game).permit(:title, :release_date, :publisher_id, :price, :image)
  end
end
