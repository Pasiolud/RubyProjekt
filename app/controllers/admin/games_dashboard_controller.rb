class Admin::GamesDashboardController < ApplicationController
  before_action :require_admin

  def index
    @games = Game.all.order(:title)
    if params[:search].present?
      # szukajka po tytule
      @games = @games.where("title ILIKE ?", "%#{params[:search]}%")
    end
  end
end
