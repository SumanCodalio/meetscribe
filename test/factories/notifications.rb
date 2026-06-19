# frozen_string_literal: true

FactoryBot.define do
  factory :notification do
    user { nil }
    organization { nil }
    title { "MyString" }
    message { "MyText" }
    is_read { false }
  end
end
