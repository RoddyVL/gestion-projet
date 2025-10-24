class WorkSession < ApplicationRecord
  belongs_to :goal

  validates :start_time, :end_time, presence: true
  validates :start_time, :end_time, uniqueness: { scope: :goal_id }

end
