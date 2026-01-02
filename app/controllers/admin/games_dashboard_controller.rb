class Admin::GamesDashboardController < ApplicationController
  before_action :require_admin

  def index
    @games = Game.all.order(:title)
    if params[:search].present?
      # Używamy ILIKE dla case-insensitive search w PostgreSQL
      # Jeśli używasz innej bazy danych, możesz potrzebować LIKE
      @games = @games.where("title ILIKE ?", "%#{params[:search]}%")
    end
  end
end
