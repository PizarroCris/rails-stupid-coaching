class QuestionsController < ApplicationController
  def ask
  end

  def answer
    @answer = ["Great!", "Silly question, get dressed and go to work!", "I don't care, get dressed and go to work!"]
    @query = params[:question].downcase
    if @query.include?("?")
      @answer1 = @answer[1]
    elsif @query.include?("to work")
      @answer1 = @answer[0]
    else
      @answer1 = @answer[2]
    end
  end
end

