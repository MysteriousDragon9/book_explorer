class AuthorsController < ApplicationController
  def index
    @authors= Author.order(:name).page(params[:page]).per(20)
  end

  def show
    @author =Author.find(params[:id])
    @books  = @author.books.order(first_publish_year: :desc).page(params[:page]).per(20)
  end
end
