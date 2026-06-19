# frozen_string_literal: true

FactoryBot.define do
  factory :notification_preference do
    user { nil }
    organization { nil }
    email_enabled { false }
    push_enabled { false }
  end
end
