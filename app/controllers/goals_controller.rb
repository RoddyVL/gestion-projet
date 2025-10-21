class GoalsController < ApplicationController

  def index
    @goals = current_user.goals
  end

  def new
    @goal = Goal.new
  end

  def create
    @goal = Goal.new(goal_params)
    @goal.user = current_user
    if @goal.save
      redirect_to categories_path(@goal)
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def goal_params
    params.require(:goal).permit(:name, :description)
  end
end
