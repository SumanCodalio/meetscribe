# frozen_string_literal: true

FactoryBot.define do
  factory :transcript do
    content { "MyText" }
    original_content { "MyText" }
    speaker_name { "MyString" }
    start_timestamp { "2026-06-15 21:55:47" }
    end_timestamp { "2026-06-15 21:55:47" }
    is_corrected { false }
    meeting { nil }
  end
end
