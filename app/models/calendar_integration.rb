# frozen_string_literal: true

class CalendarIntegration < ApplicationRecord
  belongs_to :organization
  belongs_to :user

  validates :provider, presence: true

  rhino_owner :organization
  rhino_references [ :organization, :user ]
end
