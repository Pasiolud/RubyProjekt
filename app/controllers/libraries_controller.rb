class LibrariesController < ApplicationController
  before_action :require_login

  def index
  @games = current_user.games
  end

  def destroy
    library_entry = current_user.libraries.find(params[:id])
    game_title = library_entry.game.title
    library_entry.destroy
    redirect_to libraries_path, notice: "#{game_title} usunięto z biblioteki!"
  end

  def create
    game = Game.find(params[:game_id])
    
    if current_user.games.include?(game)
      redirect_to games_path, alert: "#{game.title} już jest w Twojej bibliotece."
    else
      current_user.libraries.create(game: game)
      redirect_to games_path, notice: "#{game.title} dodano do biblioteki!"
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
