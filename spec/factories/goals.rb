FactoryBot.define do
  factory :goal do
    name { "My Goal" }
    description { "reach my goal" }
    user
  end
end
