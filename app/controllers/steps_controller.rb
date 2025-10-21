class StepsController < ApplicationController
  before_action :set_category_and_steps, only: %i[new create]

  def new
    @step = @category.steps.new
  end

  def create
    @step = @category.steps.new(step_params)
    @step.priority = @steps.last ? @steps.count + 1 : 1
    @step.completed = false

    if @step.save
      redirect_to request.referer
    else
      puts "error message: #{@step.errors.full_messages}"
      render :index, status: :unprocessable_content
    end
  end

  private


  def set_category_and_steps
    @category = Category.find(params[:category_id])
    @steps = @category.steps
  end


  def step_params
    params.require(:step).permit(:name, :description, :duration)
  end
end
