class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    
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
