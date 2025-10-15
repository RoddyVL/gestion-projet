require 'rails_helper'

RSpec.describe Availability, type: :model do
  describe "validate presence" do
    it { should validate_presence_of(:day_of_week) }
    it { should validate_presence_of(:start_time) }
    it { should validate_presence_of(:end_time) }
  end

  describe "validate association" do
    it { should belong_to(:goal) }
  end
end
