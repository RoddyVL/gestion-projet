class WorkSessionsController < ApplicationController
  before_action :set_goal, only: :create

  def create
    @work_session = @goal.work_sessions.new(start_time:, end_time:)

    if @work_session.save
      assign_steps
      redirect_to goals_path
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def assign_steps
    # to do
  end

  def start_time
    start_hour = next_availability.start_time.hour
    start_min = next_availability.start_time.min
    work_session_date.change(hour: start_hour, min: start_min)
  end

  def end_time
    end_hour = next_availability.end_time.hour
    end_min = next_availability.end_time.min
    work_session_date.change(hour: end_hour, min: end_min)
  end



  def work_session_date
    now + days_to_add.days
  end

  def days_to_add
    (next_availability.day_of_week - now.wday) % 7
  end

  def next_availability
    availabilities = set_goal.availabilities.order(:day_of_week, :start_time)
    next_availability = availabilities.detect { |availability| availability.day_of_week >= now.wday }
    next_availability ||= availabilities.first
  end

  def now
    DateTime.current
  end

  def set_goal
    @goal = Goal.find(params[:goal_id])
  end
end
