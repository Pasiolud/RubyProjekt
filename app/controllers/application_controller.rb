class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    !!current_user
  end

  def require_login
    redirect_to login_path, alert: "Musisz być zalogowany" unless logged_in?
  end

  def require_admin
    redirect_to root_path, alert: "Brak uprawnień administratora." unless current_user&.is_admin?
  end
end
