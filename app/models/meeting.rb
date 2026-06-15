# frozen_string_literal: true

class Meeting < ApplicationRecord
  belongs_to :organization

  has_many :meeting_participants, dependent: :destroy
  has_many :transcripts, dependent: :destroy
  has_many :action_items, dependent: :destroy
  has_many :summaries, dependent: :destroy
  has_many :decisions, dependent: :destroy

  validates :title, presence: true

  rhino_owner :organization
  rhino_references [ :organization ]
end
