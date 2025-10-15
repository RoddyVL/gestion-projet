class Step < ApplicationRecord
  belongs_to :category

  validates :name, presence: true
  validates :description, presence: true
  validates :duration, presence: true
  validates :priority, presence: true
  validates :completed, presence: true
end
