class Step < ApplicationRecord
  belongs_to :category

  validates :name, presence: true
  validates :duration, presence: true
  validates :priority, presence: true
end
