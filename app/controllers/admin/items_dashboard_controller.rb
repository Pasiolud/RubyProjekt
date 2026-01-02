class Admin::ItemsDashboardController < ApplicationController
  before_action :require_admin

  def index
    @items = Item.all.order(:name)
    if params[:search].present?
      # Używamy ILIKE dla case-insensitive search w PostgreSQL
      # Jeśli używasz innej bazy danych, możesz potrzebować LIKE
      @items = @items.where("name ILIKE ?", "%#{params[:search]}%")
    end
  end
end
