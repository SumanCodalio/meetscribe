# frozen_string_literal: true

FactoryBot.define do
  factory :summary do
    content { "MyText" }
    meeting { nil }
  end
end
