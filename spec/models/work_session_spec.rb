require 'rails_helper'

RSpec.describe WorkSession, type: :model do

  subject { build(:work_session) }

  describe 'validate presence' do
    it { should validate_presence_of(:start_time) }
    it { should validate_presence_of(:end_time) }
    it { should validate_presence_of(:completed) }
  end

  describe 'validate association' do
    it { should belong_to(:goal) }
  end
end
