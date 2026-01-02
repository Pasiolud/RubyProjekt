class Admin::DashboardController < ApplicationController
  before_action :require_admin

  def index
    # Ten kontroler będzie teraz tylko stroną główną panelu admina z linkami do pod-dashboardów
  end
end
