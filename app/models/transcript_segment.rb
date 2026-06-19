# frozen_string_literal: true

class TranscriptSegment < ApplicationRecord
  # associations
  belongs_to :meeting

  # rhino
  rhino_owner :meeting
  rhino_references [ :meeting ]

  # validations
  validates :speaker, presence: true
  validates :text, presence: true
  validates :timestamp, presence: true
  validates :meeting, presence: true

  # instance methods
  def display_name
    "#{speaker}: #{text.truncate(30)}"
  end
end
