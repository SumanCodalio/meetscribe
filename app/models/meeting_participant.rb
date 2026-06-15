# frozen_string_literal: true

class MeetingParticipant < ApplicationRecord
  belongs_to :meeting
  belongs_to :user, optional: true

  validates :email, presence: true

  rhino_owner :meeting
  rhino_references [ :meeting, :user ]
end
