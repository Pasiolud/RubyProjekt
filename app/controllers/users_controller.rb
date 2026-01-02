class UsersController < ApplicationController
  # Pokazuje listę wszystkich użytkowników
  def index
    @users = User.all
  end

  # Pokazuje konkretnego użytkownika
  def show
    @user = User.find(params[:id])
  end

  # Formularz rejestracyjny
  def new
    @user = User.new
  end

  # Tworzenie użytkownika (rejestracja)
  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id  # automatyczne logowanie po rejestracji
      redirect_to root_path, notice: "Zarejestrowano i zalogowano pomyślnie!"
    else
      render :new
    end
  end

  private

  # Bezpieczne parametry
  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end
