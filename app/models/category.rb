class Category < ApplicationRecord
  belongs_to :goal
  has_many :steps

  validates :name, presence: true
  validates :priority, presence: true
  validates :status, presence: true
end
