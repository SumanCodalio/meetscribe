# frozen_string_literal: true

FactoryBot.define do
  factory :action_item do
    description { "MyString" }
    due_date { "2026-06-15 21:55:57" }
    status { "MyString" }
    meeting { nil }
    user { nil }
  end
end
