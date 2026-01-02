class GamesController < ApplicationController
  def index
    @games = Game.all
  end

  def show
    @game = Game.find(params[:id])
    # Dodaj to, żeby wymusić HTML
    respond_to do |format|
      format.html
      format.json { render json: @game }
    end
  end

  def create
    @game = Game.find(params[:id])
    # Dodaj to, żeby wymusić HTML
    respond_to do |format|
      format.html
      format.json { render json: @game }
    end
  end

  def update
    @game = Game.find(params[:id])
    if @game.update(game_params)
      render json: @game
    else
      render json: @game.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @game = Game.find(params[:id])
    @game.destroy
    head :no_content
  end

  private

  def game_params
    params.require(:game).permit(:title, :publisher_id)
  end
end

def search
  @games = Game.where("title ILIKE ?", "%#{params[:q]}%")
  render json: @games
end

