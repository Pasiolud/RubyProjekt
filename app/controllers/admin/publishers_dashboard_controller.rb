class Admin::PublishersDashboardController < ApplicationController
  before_action :require_admin

  def index
    @publishers = Publisher.all.order(:name)
    if params[:search].present?
      # Używamy ILIKE dla case-insensitive search w PostgreSQL
      # Jeśli używasz innej bazy danych, możesz potrzebować LIKE
      @publishers = @publishers.where("name ILIKE ?", "%#{params[:search]}%")
    end
  end
end
