class CategoriesController < ApplicationController
  def index
    @goal = Goal.find(params[:goal_id])
    @categories = @goal.categories
    @category = Category.new
  end

  def create
    set_goal
    @category = Category.new(params_category.merge(goal: @goal, priority: set_priority))
   if @category.save
    redirect_to new_category_steps_path(@category)
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def params_category
    params.require(:category).permit(:name)
  end

  def set_goal
     @goal = Goal.find(params[:goal_id])
  end

  def set_priority
    set_goal
    categories = @goal.categories
    priority = categories.last ? categories.count + 1 : 1
  end
end
