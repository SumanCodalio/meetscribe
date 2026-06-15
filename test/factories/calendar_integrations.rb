# frozen_string_literal: true

FactoryBot.define do
  factory :calendar_integration do
    provider { "MyString" }
    access_token { "MyString" }
    refresh_token { "MyString" }
    expires_at { "2026-06-15 21:56:27" }
    organization { nil }
    user { nil }
  end
end
