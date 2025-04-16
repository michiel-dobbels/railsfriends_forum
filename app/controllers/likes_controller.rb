class LikesController < ApplicationController
  before_action :find_likeable

  def create
    @likeable.likes.create(user: current_user)
    respond_to do |format|
      format.html { redirect_back fallback_location: posts_path }
      format.js { render :create }
    end
  end

  def destroy
    @likeable.likes.find_by(user: current_user)&.destroy
    respond_to do |format|
      format.html { redirect_back fallback_location: posts_path }
      format.js { render :destroy }
    end
  end

  private

  def find_likeable
    if params[:post_id]
      @likeable = Post.find(params[:post_id])
    elsif params[:reply_id]
      @likeable = Reply.find(params[:reply_id])
    end
  end
end
