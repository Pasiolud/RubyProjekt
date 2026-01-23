class GroupsController < ApplicationController
  before_action :require_login
  before_action :set_group, only: [ :show, :remove_user, :join ]

  def index
    @groups = Group.all
  end

  def show
    @posts = @group.group_posts.order(created_at: :desc)
  end

def create
  @group = Group.new(group_params)
  @group.creator = current_user
  @group.users << current_user

  if @group.save
    redirect_to @group, notice: "Grupa utworzona pomyślnie!"
  else
    redirect_to groups_path, alert: @group.errors.full_messages.join(", ")
  end
end


  def join
    # sprawdzamy czy koles juz tu jest zeby nie bylo dubli
    if @group.users.include?(current_user)
      redirect_to groups_path, alert: "Już należysz do tej grupy."
    else
      # dodaj chlopa do grupy
      @group.users << current_user
      redirect_to @group, notice: "Dołączyłeś do grupy!"
    end
  end

  def remove_user
    unless @group.users.first == current_user
      return redirect_to @group, alert: "Nie możesz usuwać członków grupy."
    end

    user = User.find(params[:user_id])

    if user != current_user
      @group.users.delete(user)
      redirect_to @group, notice: "Członek usunięty z grupy."
    else
      redirect_to @group, alert: "Nie możesz usunąć siebie."
    end
  end

  private

  def set_group
    @group = Group.find(params[:id])
  end

  def group_params
    params.require(:group).permit(:name)
  end

  def require_login
    redirect_to login_path, alert: "Musisz być zalogowany." unless current_user
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
