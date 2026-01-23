class Admin::ItemsDashboardController < ApplicationController
  before_action :require_admin

  def index
    @items = Item.all.order(:name)
    if params[:search].present?
      # szukajka po nazwie przedmiotu
      @items = @items.where("name ILIKE ?", "%#{params[:search]}%")
    end
  end
end
