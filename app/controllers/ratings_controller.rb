class RatingsController < ApplicationController
  def new
    @request = Request.find(params[:request_id])
    @rating = Rating.new
  end

  def create
    @request = Request.find(params[:request_id])
    @rating = Rating.new(rating_params)

    @rating.request = @request
    @rating.rater = current_user
    @rating.rated =
      if current_user == @request.solicitante
        @request.solicitado
      else
        @request.solicitante
      end

    if @rating.save
      redirect_to post_request_path(@request.post, @request), notice: "Se ha calificado correctamente."

    else
      render :new, status: :unprocessable_entity
    end
  end
  
  
  private
    def rating_params
      params.require(:rating).permit(:score, :comment)
    end
end
