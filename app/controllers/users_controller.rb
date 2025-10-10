class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])

    # Only admins can view any user; others can only view their own page
    if !Current.user || (Current.user.role != "admin" && Current.user.id != @user.id)
      redirect_to root_path, alert: "You are not authorized to view this page."
      return
    end

    case @user.role
    when 'constituent'
      # Show polls from politicians in their district
      @politician_posts = Post.joins(:user)
        .where(users: { role: "politician", voting_district: @user.voting_district })
    when 'politician'
      # Show their own posts
      @politician_posts = @user.posts.order(created_at: :desc)
    when 'admin'
      # Show recent system activity
      @politician_posts = Post.includes(:user).order(created_at: :desc).limit(10)
    end
  end
end
