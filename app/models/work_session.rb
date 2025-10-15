class WorkSession < ApplicationRecord
  belongs_to :goal

  validates :start_time, presence: true
  validates :end_time, presence: true
  validates :completed, presence: true
end
