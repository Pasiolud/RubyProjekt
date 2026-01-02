class GroupPostsController < ApplicationController
  before_action :require_login
  before_action :set_group

  def create
    post = @group.group_posts.new(group_post_params)
    post.user = current_user

    if post.save
      redirect_to @group, notice: "Dodano wpis"
    else
      redirect_to @group, alert: "Treść nie może być pusta"
    end
  end

  def destroy
    post = @group.group_posts.find(params[:id])

    unless current_user == @group.users.first
      return redirect_to @group, alert: "Brak uprawnień"
    end

    post.destroy
    redirect_to @group, notice: "Wpis usunięty"
  end

  private

  def set_group
    @group = Group.find(params[:group_id])
  end

  def group_post_params
    params.require(:group_post).permit(:content)
  end

  def require_login
    redirect_to login_path unless current_user
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
