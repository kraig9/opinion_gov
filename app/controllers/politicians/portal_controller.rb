class Politicians::PortalController < ApplicationController
  before_action :set_politician
  before_action :require_politician_ownership

  def show
    @posts = @politician.posts.order(created_at: :desc)
    # Add analytics, drafts, etc. here as needed
  end

  private
    def set_politician
      @politician = User.find(params[:id])
    end

    def require_politician_ownership
      unless Current.user&.politician? && Current.user.id == @politician.id
        redirect_to root_path, alert: "You are not authorized to access this portal."
      end
    end
end