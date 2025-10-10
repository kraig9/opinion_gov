class PostsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]
  def new
  end

  def create
  end

  def index
    @posts = Post.includes(:user)
    
    # Filter by location if provided
    if params[:state].present? || params[:county].present? || params[:city].present?
      @posts = @posts.by_location(
        state: params[:state].presence,
        county: params[:county].presence,
        city: params[:city].presence
      )
    end
    
    # Group posts by government level
    @posts_by_level = @posts.group_by(&:government_level)
  end

  def show
    @post = Post.find_by(id: params[:id])
    unless @post
      redirect_to posts_path, alert: "Post not found."
    end
  end
end
