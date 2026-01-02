class Admin::PublishersController < ApplicationController
  before_action :require_admin

  def new
    @publisher = Publisher.new
  end

  def create
    @publisher = Publisher.new(publisher_params)
    if @publisher.save
      redirect_to publishers_path, notice: "Producent został dodany pomyślnie!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @publisher = Publisher.find(params[:id])
  end

  def update
    @publisher = Publisher.find(params[:id])
    if @publisher.update(publisher_params)
      redirect_to publisher_path(@publisher), notice: "Producent został zaktualizowany pomyślnie!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @publisher = Publisher.find(params[:id])
    @publisher.destroy
    redirect_to admin_dashboard_path, notice: "Producent '#{@publisher.name}' został usunięty pomyślnie!"
  rescue ActiveRecord::DeleteRestrictionError => e
    redirect_to admin_dashboard_path, alert: "Nie można usunąć producenta '#{@publisher.name}': #{e.message}"
  end

  private

  def publisher_params
    params.require(:publisher).permit(:name)
  end
end
