class GroupPostsController < ApplicationController
  before_action :require_login
  before_action :set_group

  def create
    # tu sie robi nowy post w grupie
    post = @group.group_posts.new(group_post_params)
    post.user = current_user

    if post.save
      # przekieruj po dodaniu zeby turbo zadzialalo
      redirect_to group_path(@group), notice: "Dodano wpis", status: :see_other
    else
      # jak puste to wywal blad
      redirect_to group_path(@group), alert: "Treść nie może być pusta", status: :see_other# e
    end
  end

  def destroy
    # usuwanie posta ale sprawdz czy to admin albo wlasciciel
    post = @group.group_posts.find(params[:id])

    unless current_user == @group.users.first || post.user == current_user
      return redirect_to group_path(@group), alert: "Brak uprawnień", status: :see_other
    end

    post.destroy
    redirect_to group_path(@group), notice: "Wpis usunięty", status: :see_other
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
