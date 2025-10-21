class AvailabilitiesController < ApplicationController
  before_action :set_goal
  def index
    @availability = Availability.new
    @availabilities = @goal.availabilities
  end

  def create
    @availability = @goal.availabilities.new(availability_params)

    if @availability.save
      redirect_to request.referer
    else
      render :index
    end
  end

  private

  def set_goal
    @goal = Goal.find(params[:goal_id])
  end

  def availability_params
    params.require(:availability).permit(:day_of_week, :start_time, :end_time)
  end
end
