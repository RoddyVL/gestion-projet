require 'rails_helper'

RSpec.describe Step, type: :model do
  describe "validate presence" do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:description) }
    it { should validate_presence_of(:duration) }
    it { should validate_presence_of(:priority) }
    it { should validate_presence_of(:completed) }
  end

  describe "validate association" do
    it { should belong_to(:category) }
  end
end
