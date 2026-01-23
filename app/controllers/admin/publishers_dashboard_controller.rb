class Admin::PublishersDashboardController < ApplicationController
  before_action :require_admin

  def index
    @publishers = Publisher.all.order(:name)
    if params[:search].present?
      # szukajka producentow
      @publishers = @publishers.where("name ILIKE ?", "%#{params[:search]}%")
    end
  end
end
