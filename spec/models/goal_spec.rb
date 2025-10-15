require 'rails_helper'

RSpec.describe Goal, type: :model do
  describe "validate presence" do
    it "should have a name" do
      should validate_presence_of(:name)
    end

    it "should have a description" do
      should validate_presence_of(:description)
    end
    describe "validate associations" do
      it { should belong_to(:user) }
      it { should have_many(:categories) }
      it { should have_many(:availabilities) }
      it { should have_many(:work_sessions) }
      end
  end
end
