FactoryBot.define do
  factory :step do
    name { "first step" }
    description { "This is my first step" }
    duration { "10" }
    completed { false }
    priority { 1 }
    category
  end
end
