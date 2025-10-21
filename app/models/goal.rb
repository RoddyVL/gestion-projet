class Goal < ApplicationRecord
  belongs_to :user
  has_many :categories
  has_many :work_sessions
  has_many :availabilities


  validates :name, presence: true, uniqueness: true
  validates :description, presence: true, uniqueness: true
end
