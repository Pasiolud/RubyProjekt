class WalletController < ApplicationController
  before_action :require_login

  def show
    # pokaz ile mamy pieniazkow i daj formularz do doladowania
  end

  def top_up
    # doodaj kase do portfela
    amount = params[:amount].to_d
    if amount > 0
      current_user.update_attribute(:balance, (current_user.balance || 0) + amount)
      redirect_to wallet_path, notice: "Doładowano konto o #{amount} PLN. Twój stan konta: #{current_user.balance} PLN"
    else
      # wpisz normalna liczbe
      redirect_to wallet_path, alert: "Podaj poprawną kwotę."
    end
  end
  private
  def require_login
    redirect_to login_path, alert: "Musisz być zalogowany." unless current_user
  end
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
