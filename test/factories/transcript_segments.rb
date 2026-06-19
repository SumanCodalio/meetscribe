# frozen_string_literal: true

FactoryBot.define do
  factory :transcript_segment do
    meeting { nil }
    speaker { "MyString" }
    text { "MyText" }
    timestamp { 1 }
    is_corrected { false }
    original_text { "MyText" }
  end
end
