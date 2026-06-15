# frozen_string_literal: true

class ActionItem < ApplicationRecord
  belongs_to :meeting
  belongs_to :user, optional: true

  has_many :notifications, dependent: :destroy

  validates :description, presence: true

  rhino_owner :meeting
  rhino_references [ :meeting, :user ]
end
