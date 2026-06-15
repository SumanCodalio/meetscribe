# frozen_string_literal: true

FactoryBot.define do
  factory :meeting do
    title { "MyString" }
    start_time { "2026-06-15 21:55:27" }
    end_time { "2026-06-15 21:55:27" }
    event_identifier { "MyString" }
    status { "MyString" }
    transcription_language { "MyString" }
    organization { nil }
  end
end
