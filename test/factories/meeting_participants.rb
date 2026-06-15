# frozen_string_literal: true

FactoryBot.define do
  factory :meeting_participant do
    name { "MyString" }
    email { "MyString" }
    role { "MyString" }
    meeting { nil }
    user { nil }
  end
end
