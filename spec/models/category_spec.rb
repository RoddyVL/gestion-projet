require 'rails_helper'

RSpec.describe Category, type: :model do
  describe "validate presence" do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:priority) }
    it { should validate_presence_of(:status) }
  end

  describe 'association' do
    it { should belong_to(:goal) }
    it { should have_many(:steps) }
  end
end
