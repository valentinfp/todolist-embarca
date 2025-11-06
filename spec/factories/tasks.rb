FactoryBot.define do
  factory :task do
    title { "MyString" }
    description { "MyString" }
    finish_date { "2025-11-06 17:00:50" }
    status { 1 }
  end
end
