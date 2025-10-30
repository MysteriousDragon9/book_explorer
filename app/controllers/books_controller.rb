class BooksController < ApplicationController
  def index
    @books = Book.includes(:author).order(first_publish_year: :desc)

    if params[:q].present?
      # case-insensitive by lowering both sides
      q = params[:q].to_s.downcase
      @books =@books.where("LOWER(title) LIKE ?", "%#{q}%")
    end

    if params[:author_id].present?
      @books =@books.where(author_id: params[:author_id])
    end
     @books = @books.page(params[:page]).per(20)
     @authors = Author.order(:name)
  end

  def show
    @book = Book.includes(:author, :reviews).find(params[:id])
    @review = Review.new
  end
end
