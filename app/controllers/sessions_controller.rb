class SessionsController < ApplicationController
  def new
    # formularz logowania
  end

  def create
    user = User.find_by(email: params[:email])

    if user && user.password == params[:password]
      session[:user_id] = user.id
      redirect_to games_path, notice: "Zalogowano pomyślnie!"
    else
      flash.now[:alert] = "Nieprawidłowy email lub hasło"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Wylogowano"
  end
end
