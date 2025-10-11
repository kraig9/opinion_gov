class PostsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]
  def new
    @post = Post.new
  end

  def create
    unless Current.user&.politician?
      redirect_to root_path, alert: "Only politicians can create posts." and return
    end
    @post = Current.user.posts.build(post_params)
    # Ensure post is for the politician's own district/location
    @post.state = Current.user.state
    @post.county = Current.user.county
    @post.city = Current.user.city
    @post.voting_district = Current.user.voting_district
    if @post.save
      redirect_to portal_politician_path(Current.user), notice: "Post created successfully."
    else
      render :new, status: :unprocessable_entity
    end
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
    @posts_by_level = @posts.to_a.group_by(&:government_level)
  end

  def show
    @post = Post.find_by(id: params[:id])
    unless @post
      redirect_to posts_path, alert: "Post not found."
    end
  end

  private
    def post_params
      params.require(:post).permit(:title, :body, :government_level)
    end
end
