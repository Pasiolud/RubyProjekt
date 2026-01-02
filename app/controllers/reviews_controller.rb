class ReviewsController < ApplicationController
  before_action :require_login

  def create
    game = Game.find(params[:game_id])
    review = game.reviews.new(review_params)
    review.user = current_user

    if review.save
      redirect_to game_path(game), notice: "Dodano recenzję!"
    else
      redirect_to game_path(game), alert: "Nie udało się dodać recenzji."
    end
  end

  private

  def review_params
    params.require(:review).permit(:content)
  end

  def require_login
    unless current_user
      redirect_to login_path, alert: "Musisz być zalogowany, aby dodawać recenzje."
    end
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
