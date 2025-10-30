class ReviewsController < ApplicationController
  def create
    @book =Book.find(params[:book_id])
    @review = @book.reviews.build(review_params)
    if @review.save
      redirect_to @book, notice: "Review added."
    else
      redirect_to @book, notice: "Review could not be saved."
    end
  end

  def destroy
    @book =Book.find(params[:book_id])
    @review = @book.reviews.find(params[:id])
    @review.destroy
    redirect_to @book, notice: "Review Removed."
  end

  private

  def review_params
    params.require(:reviews).permit(:rating, :body)
  end
end
