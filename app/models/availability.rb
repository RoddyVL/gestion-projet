class Availability < ApplicationRecord
  belongs_to :goal

  validates :day_of_week, presence: true
  validates :start_time, presence: true
  validates :end_time, presence: true

  # enum :day_of_week, { monday: 1, tuesday: 2, wednesday: 3, thursday: 4, friday: 5, saturday: 6, sunday: 7 }
end
