class LibrariesController < ApplicationController
  before_action :require_login

  def index
  @games = current_user.games
  end

  def destroy
    # wywal gre z konta
    library_entry = current_user.libraries.find(params[:id])
    game_title = library_entry.game.title
    library_entry.destroy
    redirect_to libraries_path, notice: "#{game_title} usunięto z biblioteki!"
  end

  def create
    # kupowanie gierki
    game = Game.find(params[:game_id])
    price = game.price || 0

    if current_user.games.exists?(game.id)
      # juz to masz ziomek
      redirect_to games_path, alert: "#{game.title} już jest w Twojej bibliotece."
    elsif current_user.balance >= price
      ActiveRecord::Base.transaction do
        # hajs z konta i dopisz gre
        current_user.update!(balance: current_user.balance - price)
        current_user.libraries.create!(game: game, purchase_date: Date.today, status: "owned")
      end
      redirect_to games_path, notice: "Kupiono grę #{game.title} za #{price} PLN!"
    else
      # brak siana to nie pograsz
      redirect_to games_path, alert: "Niewystarczające środki na zakup gry (Cena: #{price} PLN)."
    end
  end

  private

  def require_login
    unless current_user
      redirect_to login_path, alert: "Musisz być zalogowany, aby dodawać gry do biblioteki."
    end
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
